# Generating: credits, jobs and takes

Every generation spends the team's credits. The person decides what to spend;
your job is to make the decision easy and never make it for them.

## Which tool

- A shot's video take: `generate (type: seq_shot_generate)`.
- A look of a character, place or prop: `generate (type: asset_variant_generate)`.
- A shot's storyboard sheet: `generate (type: storyboard_generate)`.
  A sheet guides the shot's video only once it is starred, and the person
  decides that: star one with `shot_manage (type: storyboard_star_set)` only
  when they ask.
- A shot's blocking still, its opening frame drawn as one picture:
  `generate (type: seq_shot_still_generate)`. A drawn still is a candidate.
  The shot's clip opens on it only once it is approved, and the person decides
  that: approve one with `shot_manage (type: seq_shot_still_approve)`, or take
  the approval off with `shot_manage (type: seq_shot_still_clear)`, only when
  they ask.
- A picture or clip with no rasu.ai record behind it (a one-off image, a
  photo restyled, variations, a reference picture):
  `generate_raw (type: gen_image_generate)` or
  `generate_raw (type: gen_video_generate)`, then
  `media_show` with the jobIds to show them in rasu.ai's panel.
  A generate your client runs as a task is shown once the task completes,
  with the jobIds or mediaIds its result names.

- A character's voice sample, one line said in its voice from its likeness
  notes: `generate (type: asset_voice_generate)`. It lands in the media
  library and on the character as a voice sample. See
  [A character's voice](#a-characters-voice).
- The sound for one of a shot's finished video takes, its quoted lines
  spoken by who says them over the shot's sound effects:
  `generate (type: seq_shot_sound_generate)`. It lands as a new take of the
  shot. See [A take's sound](#a-takes-sound).
- A sound with no rasu.ai record behind it (a voice-over, a line of
  dialogue, a spoken scene with sound effects and music under it):
  `generate_raw (type: gen_audio_generate)`, then `media_show` with the
  jobId, where it plays in the panel. See [A sound](#a-sound).

Inside a project, prefer the record-backed tools. They compile the prompt from
everything the project already knows, so the result stays consistent with the
rest of the film. The raw tools are for what belongs to no record.

## Estimate, get a yes, generate

1. **Estimate.** `preview (type: seq_shot_estimate)` for a shot,
   `preview (type: asset_variant_estimate)` for an asset look,
   `preview (type: storyboard_estimate)` for a storyboard sheet,
   `preview (type: seq_shot_still_estimate)` for a blocking still,
   `preview (type: asset_voice_estimate)` for a character's voice sample,
   `preview (type: seq_shot_sound_estimate)` for a take's sound.
2. **Read `blocked` first.** If it is true, nothing would generate: `missing`
   lists each thing the shot still lacks and `refusal` says why when it is
   the model, the resolution or the shot's length. Fix those (or tell the
   person what is needed) before going on. A blocked estimate costs 0.
3. **Get a yes**, as [Generating costs money](../SKILL.md#generating-costs-money)
   says: where the person's app shows its own prompt, or they turned on
   Generate without asking, nothing is asked in chat. Otherwise ask in one
   sentence: "Shot 4 as an 8-second video on Seedance 2.0 Fast will cost 120
   credits, leaving 880. Go ahead?" Name the model when the person might care.
   Wait for a clear yes. For several shots at once, quote the total and list
   what each costs, then ask once.
4. **Generate with the receipt.** Pass the estimate's `compileReceipt`
   unchanged. If anything about the shot changed since the quote, the call is
   refused before any credits move: estimate again and, if the price changed,
   get a yes again as
   [Generating costs money](../SKILL.md#generating-costs-money) says.

## After you press generate

- The answer is a `jobId`, not a finished picture. Read it with
  `generation_read (type: gen_job_get)` and `waitMs` 6000: the read answers
  when the job ends or the wait runs out. Read again while it is still
  queued or running, until it is done, failed or cancelled. Most jobs land
  within minutes.
  A call your client runs as a task is answered when the job ends, with nothing to wait on.
- When it is done, find the result: `generation_read (type: gen_takes_list)`
  for a shot's takes, or the asset read for a look. Show it to the person.
- Picking which take goes in the cut is the person's call:
  `shot_manage (type: gen_take_cut_set)` once they choose.
- **Never press generate twice for the same thing.** If an answer was lost or
  a call timed out, look first with `generation_read (type: gen_jobs_list)`.
  A second submit for a shot already in flight returns the same job without a
  second charge, but a different request does charge again.
- A failed job refunds its credits. Retrying it with
  `generate (type: gen_job_retry)` pays again, so ask before retrying, as
  [Generating costs money](../SKILL.md#generating-costs-money) says: where
  the person's app shows its own prompt, the retry asks them itself.
- `engine (type: engine_verify)` asks the specialists to verify a finished
  take against its shot. Use it before calling a take good.

## Models and settings

`generation_read (type: gen_models_list)` lists the models, resolutions,
durations and reference limits. Leave the model out to use the person's own
default. Only change model or resolution when the person asks, or when the
estimate says the current one cannot run the shot.

## Face changes and neck review

Every face change starts with a fresh whole-person still from the chosen character
sheet, then image-to-video opening on that still. Clip-based swaps are for things,
wardrobe and props. A reference-clip face change can leave the new head sitting on
the old neck; disclose that risk before spending and offer Face change. Raw calls
remain one caller-authored request: face-changing words do not select composition.

Choose the explicit Face change workflow with `preview (type: face_change_estimate)`
and `generate (type: face_change_start)` before sending; keep its retry key for
replay. Read progress with `generation_read (type: face_change_get)` and cancel
with `generation_manage (type: face_change_cancel)`. Show the
selected sheet, preparatory still, dependent video, actual reference roles,
settings and both prices, then ask for consent to the cost as
[Generating costs money](../SKILL.md#generating-costs-money) says: where the
person's app shows its own prompt, the paid call asks them itself. Never send the old clip as the
final video's picture or edit input. For a shot, request a fresh blocking-still
candidate even when an older still exists, and wait for the person's approval;
never approve it yourself. Quote again when the approved plan moves; accept a current moved-stage quote with
`generate (type: face_change_consent_set)` only after renewed consent. For recipes,
read the recipe's own instructions and disclosures before starting.

After a face-change take lands, inspect the clip itself to find the frame where
the face is largest. Use the original-download/client inspection path available
through the media read, then review 3–5 selected frames including that frame.
Six uniform contact-sheet thumbnails alone do not establish this review. In
**each** reviewed frame require one continuous neck from jaw to collar: no edge
or colour break under the jaw, a neck wide enough for the head, and the collar
sitting on that neck. Report this neck judgement separately from the face-match
score: a high face score does not pass the join. If you cannot inspect the clip
and selected frames, report the neck review as unperformed. No server neck check,
automatic seam mark or pre-cut guarantee is supplied by this workflow.

A character's kit master portrait is a square head-and-shoulders picture of its
face. When the person asks you to make one, use the front photo they pick and
send one `generate_raw (type: gen_image_generate)` on GPT Image 2.5 Sunburst in Edit mode at 1:1 and 2K, the
photo its only input, in the wording the character-sheets reference gives
(head and shoulders, face straight to camera, on plain grey); then save its
picture as `fields.blocks.kit.portrait` with `asset_write (type: asset_update)`,
the kit written whole. Never cut it from the character's sheet: the door refuses
a look picture or one drawn from it.

Every output of a send that casts a character with a kit (its `blocks.kit` on
`asset_read (type: asset_get)`: a master portrait and locked items) gets a kit review, whatever
its rail, a face change's included. Inspect the picture itself, or, for a clip,
3–5 frames including the one where the face is largest; when no frame has a
face you can judge, any 3. For each such character:

- **Face.** Judge each frame's best face against the kit's master portrait and
  report whether it is the same person. Say "No face to score" for a frame with
  no face, "Face too small to judge" when its best face is under 112 pixels on
  its shorter side, and "No kit face" when the kit has no portrait.
- **Items.** When the kit has locked items, portrait or not, judge each item by
  its name: it is there, it is on the kit's side or finger, and it is worn as the
  kit's wearing words say ("watch, LEFT wrist, dial on the back"). Report each
  item's verdict on its own line, apart from the face.

If you cannot inspect the output and its frames, report the kit review as
unperformed. rasu.ai scores no face and checks no item on its server: these
verdicts are yours, never a mark the Studio shows. A miss is a warning to the
person; the take can still be kept, approved and cut, and credits settle as
usual.

## A sound

`generate_raw (type: gen_audio_generate)` makes an mp3 from your words. It is
priced on how long those words take to say (a video's length when it is made
to one), up to 6 minutes; get a yes for it
as [Generating costs money](../SKILL.md#generating-costs-money) says.

- **Put every spoken line in quotation marks, word for word.** The model speaks
  exactly what is quoted, and a prompt with no line to speak is refused:
  music on its own is not made.
- **Times set the timing.** A timeline such as
  `00:00-00:12 [Music] soft piano, low under the voice` and
  `00:02-00:06 Narrator (calm, slow): "The tide comes in at dawn."` places
  each line, sound effect and cue: start each timeline line with its span,
  and the last end time is the shortest the sound can run. A time inside a
  quoted line or a sentence ("meet me at 10:30") is only words.
- **Describe each voice**: perceived age, voice gender, register, texture,
  emotion and pace. Keep music quiet under speech and name three to five
  sound effects a scene, never vague words like "pleasant".
- **To speak in a real voice**, send up to 6 stored sounds as `inputs` (wav or
  mp3, 2 to 30 seconds each, 3 minutes at most together), uploaded with
  `media_upload_link` or already in the library, and name
  them `@Audio 1`, `@Audio 2` in the prompt in that order.
- **To make the sound to a video** (a take, a clip in the library), add that
  one stored video to `inputs` (mp4 or mov, 4 seconds to 6 minutes, 360p to
  1080p). The sound runs the video's length and is priced on it, at six times
  the rate of words alone. The model watches the video, so describe what is
  heard, never the video: do not name it in the prompt. Voice clips can go
  with it; pictures cannot.
- `speechRate` and `loudness` (-50 to 100) and `pitch` (-12 to 12 semitones)
  change how the voice is spoken; leave them out for the model's own. They
  are a sound's alone: a picture or a clip refuses them.

## A character's voice

`generate (type: asset_voice_generate)` makes a short voice sample for a
Character: one line, said by that character alone, from words only. rasu.ai
writes the prompt from the character's likeness notes (how it speaks, its
voice language), the delivery and the `line`, so do not write one yourself.
Quote it with `preview (type: asset_voice_estimate)` and get a yes as
[Generating costs money](../SKILL.md#generating-costs-money) says, then send
the quote's `compileReceipt`.

- `line` is spoken word for word and becomes the sample's caption. It may run
  at most 30 seconds, the longest a voice clip can be sent back to a model.
- `delivery` steers this line only (age and voice, pace, mood, accent). Leave
  it out to use the character's own notes; to change the character, change
  its likeness notes instead.
- No picture or recording is sent. To speak in a voice you already have, use
  `generate_raw (type: gen_audio_generate)` with that sound as a voice clip.
- The finished sound is in the media library and on the character as a voice
  sample; read it with `asset_read (type: asset_get)`.

## A take's sound

`generate (type: seq_shot_sound_generate)` makes the sound for one of a
shot's finished video takes: every line in quotes in the shot's beats,
spoken word for word, the beats without a line as sound effects, and the
shot's own sound under them, timed to the take's clip. rasu.ai writes the
prompt from the shot, so do not write one. Quote it with
`preview (type: seq_shot_sound_estimate)`, get a yes as
[Generating costs money](../SKILL.md#generating-costs-money) says, then send
the quote's `compileReceipt`. It is priced on the clip's length.

- Write what is said in a beat inside quotation marks, with who says it
  named before the line: `Gandalf says: "Fly, you fools."`. A shot with no
  line inside quotation marks is refused before anything is spent.
- A speaker the shot names with a voice sample is sent that sample to speak
  in; a character with none is voiced by the model, from the character's
  notes on how it speaks. The estimate lists who has a voice sample.
- The sound lands in the media library, on the shot. The take's picture
  with that sound is then added to the shot as a new take, free, as long as
  the picture (a shorter sound ends in silence); the take it came from is
  unchanged. The finished job's `shotSound.madeTakeId` is the
  new take; `shotSound.failure` says why none could be made, the sound kept.
