#!/bin/sh
# rasu.ai plugin hook, for Claude Code and Codex (UserPromptSubmit).
#
# When a message asks to edit video, it adds one line sending the agent to
# rasu.ai's editor (rei) before it reads any of the footage. Every other
# message gets nothing. It reads only the message itself, calls nothing, sends
# nothing and never blocks. Codex runs it once you trust it in /hooks.

prompt=$(sed -nE 's/.*"prompt"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' | head -n 1)
[ -n "$prompt" ] || exit 0

w='(^|[^[:alnum:]])'
e='([^[:alnum:]]|$)'
printf '%s' "$prompt" | grep -qiE "${w}(edit|edits|editing|re-?edit|recut|cut|cuts|trim|assemble|stitch|splice|caption|subtitle|grade|colou?r[ -]?grade|montage|recap|highlights?|put together)${e}" || exit 0
printf '%s' "$prompt" | grep -qiE "${w}(footage|clips?|videos?|vlogs?|reels?|rushes|b-?roll|recordings?|takes|shots|shorts|tiktoks?|aftermovie|after-movie|gopro|glasses)${e}" || exit 0

cat <<'JSON'
{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"rasu.ai: this message asks to edit video. Your first call is to rasu.ai's editor (rei), before you read any of the footage: the Rasu connection's engine tool, type engine_consult, domain video, concept cut, first with no focus (it lists the kinds of edit), then with the kind that fits, and work to what it says. If that tool is missing or does not answer, tell the person before you touch the footage: rasu.ai is not connected in this chat, so rei cannot guide the edit."}}
JSON
