---
name: rasu
description: >
  Make pictures and video with rasu.ai through its MCP server (named rasu):
  any image, photo, restyle, variation, thumbnail, ad, character, storyboard,
  clip or film the person asks for, even when they do not name rasu.ai, and
  anything in their rasu.ai projects, sequences, shots, characters, Worlds,
  cuts or scripts. Use it to make, plan, direct, storyboard, write, generate,
  show, review, edit, caption or fix any of it. Covers one-off pictures and
  clips shown in rasu.ai's own panel in the chat, review notes pinned on a
  video, finding the right project first, the shot method (consult the
  specialists, write, then check), making a character sheet that looks like
  a real person, assembling and finishing a cut the way a short-form editor
  would, keeping a project's script, getting a yes before spending credits
  (from the app's own prompt where it shows one, else on an approval link or
  by quoting them in chat), and recovering from refusals and missing tools instead of retrying
  blindly.
---

# Working in rasu.ai

rasu.ai turns stories into video. The person you are helping is a filmmaker,
writer or producer, not an engineer. They talk about "the diner scene", "Mara"
or "shot three"; you turn that into the right calls. The rasu.ai MCP server
sends its own short instructions when you connect. This skill is the judgment
around them: what to do first, in what order, and what to do when something
goes wrong.

## Five rules that hold everywhere

1. **Plain words, always.** Never ask the person for an id, a rev, a tool name
   or a parameter. Look it up by name. If two things share a name, describe
   them ("the Black Queen project in the Chess World, or the one on its own?").
2. **Read before you write.** Every write takes the record's current `rev`
   from a fresh read. Never guess one, never reuse one from ten minutes ago.
3. **Never spend credits without a yes** (unless the person turned on
   Generate without asking). Where their app shows its own prompt, the paid
   tool asks them itself; one they do not answer there, or any call
   otherwise, answers with an approval link to send them. See
   [Generating costs money](#generating-costs-money).
4. **A refusal is an answer, not noise.** It says why. Fix that cause, then
   try once more. Never loop the same call.
5. **Never decide the story for them.** Story form, tone, who a character is:
   ask when it is not written down. Suggest, then wait.

## Any picture or clip

When the person asks for an image or a video that belongs to no project (a
picture, a photo restyled, four variations, a thumbnail, an ad still, a short
clip), make it in rasu.ai without a project:

1. Say what you will make, on which model and how many, and get their yes as
   [Generating costs money](#generating-costs-money) says: where their app
   shows its own prompt, the paid tool asks them itself, and one left
   unanswered comes back as an approval link to send them.
2. Make each one with `generate_raw (type: gen_image_generate)` or
   `generate_raw (type: gen_video_generate)`, once per variation. A
   voice-over, a spoken scene or a sound made to a clip is
   `generate_raw (type: gen_audio_generate)`;
   [generating](references/generating.md#a-sound) says how to write one.
3. Straight away, show them with `media_show`, passing the jobIds. rasu.ai's
   own panel draws them in the chat and fills each one in as it finishes, so
   do not poll the jobs first.
   A generate your client runs as a task is shown once the task completes,
   with the jobIds or mediaIds its result names.
4. The person picks one, or asks for a video from it or more like it, in the
   panel. That arrives as their own message naming the file's mediaId: act on
   it like any other request, getting a yes again before you spend, as
   [Generating costs money](#generating-costs-money) says.
5. Where no panel appears (a terminal agent), look at each with
   `asset_read (type: media_look)` and give the person links from
   `asset_read (type: media_download)`.

A film, an episode or anything in a project follows the shot method below.

## Review notes

To have the person review a video (a take, a downloaded cut), show that one
video with `media_show`. The panel becomes a review player: they play it, pin
notes on a moment and a point of the frame, and send the open ones to you as
a message, each with its time (minutes:seconds.tenths), where on the frame,
and their words. Fix what each asks, then tick it done with
`library_write (type: review_comment_resolve)` once the new take answers it.
`media_show` with the video's mediaId answers its notes again whenever you
need them. A version of an edit also shows the edit's other versions, to
switch between, and Approve. Every note, tick and approval there is the same
record the studio's Review page shows, both ways.

To have them pick shots on a contact sheet, call `media_show` with its
`sequenceId` alone: Keep, Drop, Steady and a note on each shot, saved on the
project's Storyboard page as they press, and Send picks. Before the shots,
offer the edit's look the same way: `sequence_write (type:
sequence_sheet_looks_set)` with two to four looks, each their own frame graded
that way, and optionally paces; the panel shows Pick the look, and the pick is
saved on Storyboard and read on the sequence.

## First call: find where you are

Before anything else, work out which project the person means.

- A pasted handle such as `shot:opening-m2p8q1z0aa-3` or `asset:mara-7hk2l0x9qe`:
  open it with `studio_read (type: handle_get)`. It tells you what it is and
  which ids to use next. Do this before searching by name.
- A project named in words: `studio_read (type: studio_projects_list)`, match
  by name, then `studio_read (type: project_get)`. Its `form` field is the
  story form (feature, episode, short or ad), which the shot method needs.
- Nothing named: list the projects and ask which one, in a single short
  question. An empty list is not an error; offer to start one with
  `project_write (type: project_create)` once they want it.
- A script belongs to its video project: `studio_read (type: document_list)`
  shows the project's script documents. See [Scripts](#scripts).

Then read what you are about to touch: `sequence_read (type: seq_sequences_list)`
and `sequence_read (type: seq_shots_list)` for sequences and shots,
`asset_read (type: asset_list)` for characters, places and props.

If the person belongs to more than one team, some tools also take a team; the
server says so in its answer. Ask which team only when it matters and they
have not said.

## The shot method

Whenever you plan, direct, create or improve shots, follow the method the
server describes, every time, without being asked. In short:

1. Know the story form. If the project has none, ask whether it is a feature
   film, an episode, a short or an ad, and save the answer as `fields.form`
   with `project_write (type: project_update)`. Never pick one yourself.
2. Before any shot, consult on the project and write its look and physics
   once with `project_write (type: project_style_update)`: every shot shares
   them, so never write them per shot. Before the first shot of a sequence,
   record its cast and the bonds and stances its script shows with
   `world_cast`, then consult on the sequence itself.
3. Create each shot with `seq_shot_create`: number, intent and the characters
   in it.
4. Consult on the shot once, with no focus: that one reply proves every
   update. Then write it with `seq_shot_update`, passing its `evidenceId` in
   `evidenceIds`.
5. Judge your own work against what the consults said. The server gives
   context and standards; it does not grade taste.
6. A shot write's reply carries the shot's checks. Answer each finding, and
   call `engine (type: engine_check)` on the shot again while any is pending.

The details that make this go well, including what each consult focus is for
and how to handle findings, are in [the shot method](references/shots.md).
Read it before you direct your first shot in a session.

## Character sheets

A character's sheet is what every later picture and clip of them copies. When
the person wants one, above all of a real person, follow
[character sheets](references/character-sheets.md): their best original photos
asked for first, pictures of one current look only, their height and one
full-body photo asked (it carries how their clothes sit), a master portrait
made from their best neutral, mouth-closed photo, GPT Image 2.5 Sunburst at 2K,
each item they wear named and confirmed with them, then pictured on its own, a
likeness check beside a real photo before anything else, and a sheet never
edited and never made from an earlier sheet: any change or grain fix is a new
picture from the photos, the master portrait and the item pictures. Read it
before the first sheet in a session.

## Generating costs money

Generation spends the team's credits. Before any call to `generate` or
`generate_raw`:

1. Estimate it. For a shot, `preview (type: seq_shot_estimate)`; for an asset
   look, `preview (type: asset_variant_estimate)`; for a raw picture, clip or
   sound, `preview (type: gen_raw_estimate)`; for a storyboard sheet,
   `preview (type: storyboard_estimate)`; for a shot's blocking still,
   `preview (type: seq_shot_still_estimate)`. Estimate whichever way the yes
   comes: the estimate gives the receipt, says whether anything would
   generate at all, and warns of what is missing.
2. Get the person's yes. The server tells you when you connect which of these
   holds, and this is the one place the skill says what each one means:
   - **Their app shows its own prompt.** Each paid tool asks them to confirm
     its cost itself, so call it without quoting the cost or waiting for a
     yes in chat first. Where the server gives approval links, one they do
     not answer within a minute, or that their app cannot show, answers with
     a link instead, as below, and for a while after that their calls answer
     with a link at once.
   - **They turned on Generate without asking** (Settings, Model defaults).
     Generate without quoting or waiting, and do not mention cost unless they
     ask. Never tell anyone to turn that setting on to save time; it is their
     choice.
   - **You work on your own** (an API key, or an app its person marked as an
     agent working on its own). No paid tool ever asks in a form. With a
     Credits per 24 hours budget, generate without quoting or waiting while
     it fits, and pass on a refusal for the budget as it is worded, with its
     approval link if it has one. With no budget, do what the server says of
     the last two cases below: send the approval link where it gives one,
     else quote and wait; or generate unasked when Generate without asking
     is on. Where the server gives links, deletes and moves always answer
     with one.
   - **Otherwise,** where the server gives approval links, a paid call,
     delete or move that needs their yes answers with an approval link
     instead of running: send them the link, and once they approve it on
     rasu.ai, make the same call again. It runs once, at the price they saw.
   - **No prompt and no link.** Where the server says to quote and wait,
     quote the estimate's cost and wait for their yes, then generate with its
     `compileReceipt`.
3. Generate with the estimate's `compileReceipt`, unchanged.
4. Wait for the job and show the result. A call your client runs as a task is
   answered when the job ends, with nothing to wait on.

The full flow, including a blocked estimate, polling and takes, is in
[generating](references/generating.md).

## Editing a cut

When the person wants a video assembled, tightened, captioned, graded or
delivered, name the kind of edit first, and ask when it is unclear. Then
consult the Editor (REI, Rasu Editing Intelligence) before you edit:
`engine (type: engine_consult)` with domain video, concept cut and that kind
as the focus: one of the kinds in [Editing](references/editing.md), such as
`talking-head`, `booth-recap`, `talk-clips` or `beat-montage`. Add the
sequence's id when the edit is a cut on rasu.ai. It answers with the current
guidance for that kind alone. Before a pass over the edit, consult the pass
the same way: `colour-pass`, `sound-pass`, `titles-pass`, `motion-pass`,
`generated-shots`, `generated-cut`, `generated-voices`, `export-check` or
`working-method`.

A cut write's reply carries `checks`, the Editor's findings on what you just
changed: fix each one or dismiss it with a reason, and list them all with
`engine (type: engine_check)` with domain video and concept cut. Before you
promise a finish, say what the download holds today: the storyline only, with
each clip's own sound, a basic grade, captions and a clip's scale, position
and shake, and no music row, transitions or loudness correction yet. You
cannot hear a clip there, so ask the person for the times of words and beats,
and to confirm anything that depends on sound.

[Editing](references/editing.md) is the baseline: work from it when rasu.ai
gives no answer. Read it before the first cut in a session.

## Scripts

A video project keeps its script as a document of its own. Start one with
`project_story (type: document_create)` and kind `script`; you choose its
`documentId`. Every revision is `project_story (type: document_version_append)`
with the complete text and the document's current `rev`: earlier versions
are never rewritten, so a correction is one more append, and a version that
leaves a scene out has cut it. Before revising, ask the Screenwriter:
`engine (type: engine_consult)` with domain video, concept document and the
document's id reads the script whole. Notes and other markdown are files,
written with `project_story (type: file_write)`, never script versions.

rasu.ai never reads a script for who its people are to each other: you do.
Before you write a script's shots, record what it shows between its
characters, as [the sequence](references/shots.md#before-the-first-shot) describes.

## When something goes wrong

- **Refused:** read the reason and fix that cause. A stale `rev` means re-read
  and redo your change on the fresh record; a missing consultation means
  consult the roles it names; a blocked estimate names what is missing.
- **A tool you expect is not in your list:** it is probably switched off in
  the client, or the connection lacks a permission. Tell the person which
  tool to turn on, and where. Never say rasu.ai cannot do it.
- **Not connected at all:** the server is added separately from this skill.
  Point them to the setup steps in the
  [README](https://github.com/rasu-ai/rasu-skills#readme).

More cases, and how to explain each to the person, are in
[recovery](references/recovery.md).

## Deleting

`delete` removes records with no undo, and ignores any change made
since you read the record. Only delete what the person asked you to delete, by
name, after saying exactly what will go. Prefer archiving (most write tools
offer it) when they only want something out of the way.
