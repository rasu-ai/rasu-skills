#!/bin/sh
# rasu.ai plugin hook, for Claude Code and Codex (UserPromptSubmit).
#
# When a message asks to edit video, it adds one line sending the agent to
# rasu.ai's editor (rei) before it reads any of the footage. It reads only the
# message itself, calls nothing, sends nothing and never blocks. Codex runs it
# once you trust it in /hooks.
#
# A message asks to edit video when one sentence has an edit word and a footage
# word (the two lists below, any ASCII case) with at most three words between
# them, in either order. A spaced or hyphenated form (b-roll, re-edit, colour
# grade, put together) is one word. Words are runs between whitespace (space,
# tab and every other character below U+0020), so red,blue,green is one word.
# A re- form of an edit word (re-cut, re-grade) is an edit word. A listed word
# counts only standing alone: one touching a letter, digit, _ / \ - @ #, or a
# run of . with one of those after it, is a name (video.tsx, video_id,
# ./clips). Other ASCII punctuation is an edge, a run of . before anything
# else included (clips... and clips." count). A sentence ends at a line break,
# at ; or at a run of . ! ? before whitespace or the end. Every character
# outside ASCII counts as a letter, so a listed word touching one (clips
# followed by a full-width full stop) does not count.
#
# The message arrives JSON-escaped and is decided as typed: every escape is the
# character it encodes, a \uXXXX at U+0080 or above is a letter like the raw
# character, escapes pair left to right (\\n is \ then n), and an escape JSON
# forbids is a letter.

LC_ALL=C
export LC_ALL

prompt=$(sed -nE 's/.*"prompt"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' | head -n 1)
[ -n "$prompt" ] || exit 0

printf '%s\n' "$prompt" | awk '
function add(t, c,   p) {
  # t: n name character, w whitespace, b sentence break, s . ! or ?, e edge
  # at counts runs between whitespace, so an edge splits a word but adds none.
  if (t == "w" || t == "b") run = 0
  else if (!run) { run = 1; at++ }
  # pend holds the run of . ! ? so far: only dots before a name character
  # join the word (video.tsx, ../clips); before anything else they are an edge.
  if (pend != "") {
    if (t == "s") { pend = pend c; return }
    p = pend; pend = ""
    if (t == "w" || t == "b") { word(); sentence(); return }
    if (t == "n" && p ~ /^[.]+$/) tok = tok p
    else { word(); edged = 1 }
  }
  if (t == "n") { tok = tok c; return }
  if (t == "s") { pend = c; return }
  word()
  if (t == "b") sentence()
  else if (t == "e") edged = 1
}
function ascii(v, c) {
  if (v == 10 || v == 13 || c == ";") add("b")
  else if (v <= 32) add("w")
  else if (c == "." || c == "!" || c == "?") add("s", c)
  else if (index(names, c)) add("n", tolower(c))
  else add("e")
}
function word(   k) {
  if (tok == "") return
  if (!edged && ((prev == "put" && tok == "together") || ((prev == "colour" || prev == "color") && tok == "grade"))) { at--; k = "e" }
  else k = kind[tok]
  if (k == "e") { lastE = at; if (lastF && at - lastF <= 4) hit = 1 }
  if (k == "f") { lastF = at; if (lastE && at - lastE <= 4) hit = 1 }
  prev = tok; tok = ""; edged = 0
  if (hit) exit
}
function sentence() { at = 0; lastE = 0; lastF = 0; prev = ""; edged = 0 }
BEGIN {
  n = split("edit edits editing reedit recut cut cuts trim assemble stitch splice caption subtitle grade colorgrade colourgrade color-grade colour-grade montage recap highlight highlights", w, " ")
  for (i = 1; i <= n; i++) { kind[w[i]] = "e"; kind["re-" w[i]] = "e" }
  n = split("footage clip clips video videos vlog vlogs reel reels rushes broll b-roll recording recordings takes shots shorts tiktok tiktoks aftermovie after-movie gopro glasses", w, " ")
  for (i = 1; i <= n; i++) kind[w[i]] = "f"
  for (i = 1; i < 128; i++) code[sprintf("%c", i)] = i
  names = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_/\\-@#"
  hex = "0123456789abcdef"
  esc["n"] = 10; esc["r"] = 13; esc["t"] = 9; esc["b"] = 8; esc["f"] = 12
  esc["\""] = 34; esc["\\"] = 92; esc["/"] = 47
}
# "~" never ends up in a word otherwise, so it stands for a letter outside ASCII.
{
  s = $0; len = length(s); i = 1
  while (i <= len) {
    c = substr(s, i, 1); i++
    if (c != "\\") {
      if (c in code) ascii(code[c], c)
      else add("n", "~")
      continue
    }
    d = substr(s, i, 1); i++
    if (d in esc) { ascii(esc[d], sprintf("%c", esc[d])); continue }
    u = tolower(substr(s, i, 4))
    if (d == "u" && u ~ /^[0-9a-f][0-9a-f][0-9a-f][0-9a-f]$/) {
      i += 4
      v = 0
      for (j = 1; j <= 4; j++) v = v * 16 + index(hex, substr(u, j, 1)) - 1
      if (v >= 128) add("n", "~")
      else ascii(v, sprintf("%c", v))
      continue
    }
    add("n", "~")
  }
}
END {
  if (!hit) { pend = ""; word() }
  exit !hit
}' || exit 0

cat <<'JSON'
{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"rasu.ai: this message asks to edit video. Your first call is to rasu.ai's editor (rei), before you read any of the footage: the Rasu connection's engine tool, type engine_consult, domain video, concept cut, first with no focus (it lists the kinds of edit), then with the kind that fits. Read each reply in full: it is the method for the whole job, not a place to start from. Then consult every focus the reply lists in consultNext, in its order, each pass before you make it, and again at each new version. Where the reply carries editorKit, offer rasu.ai's editor kit before the first cut (studio_read, type editor_kit_get). If that tool is missing or does not answer, tell the person before you touch the footage: rasu.ai is not connected in this chat, so rei cannot guide the edit."}}
JSON
