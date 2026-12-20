# Editing: assembling and finishing a cut

This is how an experienced short-form editor builds and finishes a cut,
held to what rasu.ai's own cut can do today. The numbers are where to start;
the person's eye and ear overrule them. An edit of the person's own footage
follows rei's standards instead, consulted pass by pass (see the skill).

## 1. Say what the download holds before you promise a finish

The download is one .mp4 of the storyline. Tell the person so, in plain words.

**In the file today:**

- The storyline's clips in order, as trimmed, sped up, slowed or reversed, at
  up to 1080p and 30 frames a second. A gap, or a shot with no take, is black
  and silent.
- Each storyline clip's own sound at its level, with its fades, under its
  role's and the master's fader and mute.
- Each sound effect on a sound row, a sound from rasu.ai's free sound library
  included, at its level and fades under the sound effects fader and the
  master's, silent when its row is hidden, muted or not the soloed one.
- A basic grade on each clip: exposure, contrast, saturation, a warm or cool
  tint and a vignette (lift, gamma and gain fold into brightness and
  contrast). The sequence grade's exposure and contrast sit under every clip.
- Captions, drawn into the picture. Where the server's encoder cannot draw
  text they are a subtitle track a player switches on, and the job says so.

**Not in the file yet:**

- Any other row: a picture above the storyline, a music row, sound detached
  from its picture, an adjustment clip.
- Transitions: every one is a straight cut.
- A LUT, curves, and a saved Look applied to a clip, which counts as a LUT.
- Crop, rotation, opacity, masks and keys. A storyline clip's scale and
  position (keyed or not, so a punch-in, a slow push or an eased pan) and its
  camera shake are in the file.
- A hold (the viewer freezes the frame, the file plays on), split edits, pan,
  frame blending, and a clip's equaliser, compressor, limiter, de-esser,
  reverb or duck.
- Loudness: the cut stores a target and a peak ceiling; nothing applies either.

**What you cannot perceive.** rasu.ai has no transcript, no silence or beat
detection and no loudness reading. `asset_read (type: media_look)` shows a clip
as six frames marked with their times, and nothing of its sound. So you cannot
hear. Where a word starts, which take is cleanest, where the beat falls: ask
the person for the times, or a transcript with timings made elsewhere, then
ask them to play the result and confirm it. If your own environment can analyse
a file, `asset_read (type: media_download)` gives you the original; say those
readings are yours, and still ask the person to listen.

## 2. Name the edit before you cut

Which of these is it? When it is unclear, ask; never pick. The id is what you
name as the Editor's focus.

**One person to camera**

- `talking-head`: The sit-down talking head or rant: a lean tight cut, phrase captions, two sizes.
- `hype-reel`: Sit-down reel under an upbeat bed: cuts between wide and a punch-in, captions on a box.
- `calm-reel`: Sit-down reel under a serious bed: one calm framing, captions on a box.
- `client-update`: A client reports results to camera: a tight cut, captions in the audience's language.
- `captions-only`: Captions, and a bed if asked, on a finished cut: no re-cut, rescale or regrade.
- `vlog-band`: Landscape phone vlog sent as a 9:16 reel: a 16:9 band, POV title above, small subs.
- `explainer-reedit`: A finished presenter-led explainer short re-edited on top of its export: hook, graphics, sound.
- `brand-explainer`: A brand's presenter, panel or office walk-through, 35-90 s: eased zooms, graphics, sound on graphics.

**A story told or sold**

- `story-promo`: 60 s brand or founder story: live or generated shots, voice-over, music cut to picture.
- `ugc-promo`: Phone UGC for a local brand, 20-60 s: a title band, offer bells, a comment or follow ending.
- `kinetic-story`: Voice-led story over sync and picture, word-by-word kinetic text: a call, trip or lesson.
- `pov-vlog`: One outing filmed first person (a meal, a venue, a trip), 60 s to 2.5 min, in the order it happened.
- `motion-graphics`: Animated editorial explainer built from photos, cut-outs, serif titles and drawn lines.

**An event**

- `speaker-recap`: Seminar, summit or talk: a 30-40 s recap carried by the speaker's own sound bites.
- `montage-recap`: Activation, expo or launch: a fast 45-60 s music-led montage of people, product, signs.
- `booth-recap`: One brand's stand at a conference: a fast 45-60 s montage ending on its logo.
- `festival-recap`: Festival or big show night, the same style as a concert: a daily recap, a 2-3 min cut or an aftermovie in chapters.
- `after-movie`: Festival or concert after movie for social, 30-90 s: drops built on action and light.
- `show-recap`: A ticketed stage show told as an arc: arrival, the wait, the reveal, the acts, the climax.

**Talks and interviews**

- `speaker-segments`: Long event recordings split by speaker into segments and soundbites, with an index.
- `talk-clips`: A long stage talk or panel cut into about 1-minute 9:16 reels, one idea each.
- `testimonial`: Client or partner interviews cut one video per speaker, in one system across a series.
- `street-interview`: One question asked of many guests at an event, cut to a 30 to 45 s vertical.
- `interview`: A sit-down interview or podcast between two or more people, whole or in clips.

**Cut to music**

- `beat-montage`: Music-led montage with no speech: day in the life, city postcard, dialogue into montage.
- `night-montage`: Night or city montage to a song with a drop, every clip graded to one amber-teal night.
- `concert-montage`: Concert film on a song, the same style as a festival: hero shots on the drops, ramps and scales throughout.
- `pov-reel`: Vertical phone reel of 30 s or less: a short spoken setup, then a beat-cut payoff. Not a walk-through.
- `sports-ramp`: Athlete or training montage on the beat with speed ramps and static punch-ins.
- `party-edit`: Birthday or party reel to a song: mostly slow motion, the peak moment on the hardest hit.
- `trend-reel`: A song line said to camera, the song takes over on the next line, then a beat-cut montage.

**Built from generated shots**

- `film-copy`: A known film scene remade shot for shot from generated shots, with a new cast and lines.
- `comedy-sketch`: A short comedy sketch, parody or format copy built mostly from generated shots.

**Stills**

- `thumbnails`: Cover still for a finished video: a real photo with the full hook line behind the head.
- `carousel`: 4:5 then-vs-now carousel: each slide split now over then, ending on a full-bleed message.

**Passes.** A pass is a focus too, consulted by name before that pass over
any kind of edit, beside the kind and never in place of it:

- `footage-prep`: Reading the files right before anything is cut.
- `speech-pass`: Choosing and tightening the words.
- `selects-pass`: Which shots go in, which stay out and where a shot may sit.
- `signature-moves`: Moves to offer the person, each with its moment.
- `motion-pass`: Speed, ramps, slow motion and steadying.
- `colour-pass`: Matching shots, the look, stage light, the film finish.
- `skin-pass`: Faces in the grade, one skin from take to take.
- `sound-pass`: Designed sound, levels, voice joins, the mix.
- `titles-pass`: Titles, tracked words, captions and name titles.
- `generated-shots`: Planning and making generated shots.
- `generated-prompts`: What a picture or video model is told and shown.
- `generated-cut`: Cutting generated clips into an edit and holding continuity.
- `generated-voices`: Generated and converted voices.
- `export-check`: The checks on a file before it is sent, and how it is sent.
- `notes-round`: Reading a person's notes as they meant them, and answering them.
- `working-method`: The plan, the budget and the revision round.

Some craft the cut cannot build: text other than captions, motion graphics,
a second aspect ratio, stills, a transcript, a measured loudness, a LUT or
curves in the file. Tell the person it is not in the cut, and never fake it
with what the cut has.

Also say what that kind needs that the file cannot hold: pictures
over a speaker's voice need a second picture row or a split edit, and a
montage needs its music row. Cut to the times the person gives you.

## 3. Build it in this order

1. Read the cut with `sequence_read (type: seq_cut_get)`. Every cut write
   carries the cut's `docVersion`: take it from that read, then from each
   write's answer. On a conflict, read again and redo your change.
2. Put the footage on the storyline: every picked take at once with
   `cut_edit (type: cut_picks_place)`, or one clip, an uploaded file included,
   with `cut_edit (type: cut_lane_clip_add)`. Which take a shot plays is the
   person's call; `cut_edit (type: cut_clip_take_replace)` tries another in one
   slot.
3. Trim and order with `cut_edit (type: cut_clip_update)`, blade with
   `cut_edit (type: cut_clip_split)`, and take a stretch out and close the gap
   with `cut_edit (type: cut_range_edit)`. Times are seconds. The file is cut on
   whole frames: one frame is about 0.04 s at 24 or 25 frames a second.
4. Set sound, then colour, then captions last: closing a gap on the storyline
   moves no caption, so an early caption ends up over the wrong words.
5. Save a version, then download and check (section 12).

## 4. Structure

- **Hook inside the first 2 to 3 seconds**, on the most arresting line that is
  true. A deliberate opener the speaker recorded wins over your choice.
- **Keep every distinct supporting line.** Cut repeats, never substance.
- **Hold about 0.45 s after the last word** before the ending, so it lands.

## 5. Cutting speech

You need each word's times from the person (section 1). With them:

- **Take out pauses over about 0.10 s inside a thought.** Never eat a word.
- **Leave about 0.04 s before a word and 0.06 s after it:** tails run long.
- **A piece under about 0.3 s reads as a glitch.** Join it or drop it.
- **Fade both sides of every voice cut, about 5 frames,** since a hard audio
  cut clicks. A clip's `fadeIn` and `fadeOut` hold tenths of a second, so 0.2 s.
- **Of a line said twice, keep only the cleanest complete take.** Ask which.

## 6. Pacing

- **Talking head:** something changes on screen every 2 to 2.5 s, the longest
  stretch with nothing new is about 6 s, and an average shot is about 3 s. The
  changes you have today are a cut to another take or angle and a new caption.
- **Montage:** a median shot of about 0.6 s. Shots last 1, 1.5 or 2 beats,
  with short flurries of half-beat cuts after a drop and runs that speed up
  into one. A beat is 60 divided by the tempo, in seconds: ask the tempo and
  where the drop falls.

## 7. Montage grammar

- **Use every shot once.** Check the cut for a take or file placed twice.
- **Start a moving shot already moving:** trim in past the start of the move.
- **Order a run by direction of movement,** and cut inside the blur of a whip.
- **Uneven shot lengths, on purpose.** Equal lengths read as a slideshow.
- **Land the music's drop on a picture frame you chose,** and keep the last
  spoken word at least 0.5 s clear of it.
- **No zoom, text or slow motion until the person asks.**

## 8. Captions

- **Short phrases, 2 to 5 words,** one caption each: add it on the captions row
  with `cut_edit (type: cut_lane_clip_add)`, its words as the label, and change
  the words with `cut_finish (type: cut_caption_update)`.
- **A caption never straddles a cut.** It starts and ends inside one clip.
- **One typeface per video.** The cut has one caption style, set with
  `cut_finish (type: cut_caption_track_update)`. Never override the typeface on
  a single caption.
- **Everything inside the safe area.** Leave the style's `title.safe` on title
  safe, 10 percent of the frame, its default. rasu.ai wraps a caption at its
  spaces between those margins; keep it to two rows of about 40 characters.
- The studio advises against a caption under a second or over 20 characters a
  second. Phrase captions often trip the first; nothing is refused.

Not possible yet, so say so: timing to each word (you place every caption by
hand from the person's times), an emphasised word (a caption has one style;
capitals are the only emphasis), motion, and a second language.

## 9. Sound

- **The targets:** the voice clearly above any music, by about 8 LU; music as
  one instrumental pass, never looped; the finished piece at about -14 LUFS,
  with true peak at or under -1 dBTP.
- **You can set** each clip's level and fades with
  `cut_edit (type: cut_clip_update)`, and each role's and the master's fader
  and mute with `cut_manage (type: cut_update)`. Say nobody has heard them.
- **Sound effects:** take each from the person's own library first, then from
  rasu.ai's free sound library: search it with `asset_read (type: sfx_list)`,
  place a sound with `cut_edit (type: cut_sfx_place)`, or hand its file to an
  edit on their computer with `asset_read (type: sfx_file_get)`.
- **You cannot** measure LU, LUFS or true peak, normalise the file, duck music
  under speech or put a music row in the file. Tell the person all three
  targets have to be measured and met outside rasu.ai for now.

## 10. Colour

- **One look across the whole cut:** the same values on every storyline clip,
  or the sequence grade for exposure and contrast. A saved Look applied to a
  clip is not in the file (section 1).
- **For social, bright and natural:** a little saturation, about 12 percent
  (`basicSaturation` 1.12), and no skin smoothing.
- **Fix a colour cast before styling.** Only a warm or cool tint reaches the
  file; a green or magenta cast cannot be fixed here, so say so.
- You see six frames of a clip: ask the person to judge the colour.

## 11. Versions and notes

- **Save a version before a round of notes,** named for the round, with
  `cut_manage (type: cut_version_create)`.
- **Never overwrite a version someone commented on.** Change the working cut
  and save a new version; the one they saw stays as it was. A restore with
  `cut_manage (type: cut_version_restore)` replaces the working cut: save first.
- **Answer every note in one line:** done, done differently and how, or not
  possible and why. Tick a note left as a marker with
  `cut_manage (type: cut_marker_update)`, and show what changed with
  `sequence_read (type: seq_cut_version_diff_get)`.
- **Propose a fix for a guest's note on a cut link; never apply it.** Send
  the notes it answers and its moves, trims or other takes of the same shot
  with `cut_manage (type: cut_fix_propose)`. A team member says yes in the
  studio. Read where it stands with
  `sequence_read (type: seq_cut_fixes_list)`, and propose again when it reads
  stale.
- **Say what you could not see or hear.**
- **File a lesson when an edit goes wrong.** With
  `library_write (type: lesson_add)`: when a note is
  a rule for every future edit of its kind, a fix did not hold, a check failed
  twice for one reason, a step could not run for a missing tool or file, or
  the edit took notes on its third version. Give the rule in one sentence, the
  person's words, what went wrong and what fixed it. Name no client. It stays
  in their team, so ask no one; an Admin approves it on the Lessons page, or
  tells you to with `library_write (type: lesson_decide)`. Decide one only
  after they have answered about that lesson, and send their words as `said`.
- **Follow the team's own rules.** A cut's consult may answer `teamRules`, the
  lessons this team approved: each is a standard, over one it differs from.

## 12. Download and check

`cut_finish (type: cut_download)` is free and changes nothing;
`cut_finish (type: film_download)` is the same for a whole film, every
sequence with a clip on its storyline in story order. Read its job
with `generation_read (type: gen_job_get)` and `waitMs` until it is done.
A call your client runs as a task is answered when the job ends, with nothing to wait on. The
finished job lists what the file left out as warnings: relay every one. Look
at the file with `asset_read (type: media_look)`, hand it over with
`asset_read (type: media_download)`, and ask the person to watch it with the
sound on before anyone calls it finished.
