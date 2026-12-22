# rasu.ai Agent Skills

Agent skills for making films with [rasu.ai](https://rasu.ai): the studio that turns stories into video, with consistent characters and shots from one episode to the next.

You can [read SKILL.md on GitHub](https://github.com/rasu-ai/rasu-skills/blob/main/skills/rasu/SKILL.md) or fetch its [raw Markdown](https://raw.githubusercontent.com/rasu-ai/rasu-skills/main/skills/rasu/SKILL.md).

## Install

The skill works through the rasu.ai MCP server, so connect that first, then install the skill with one of the methods below.

### Connect rasu.ai

In Claude Code, run:

```bash
claude mcp add --transport http rasu https://api.rasu.ai/mcp --scope user
```

In Codex, run:

```bash
codex mcp add rasu --url https://api.rasu.ai/mcp
codex mcp login rasu
```

The sign-in command waits up to 5 minutes for you to approve in the browser, so leave it running; if it stops first, run it again.

In any other agent, add a remote MCP server named `rasu` with the URL `https://api.rasu.ai/mcp` (Streamable HTTP). No API key is needed: the first time your agent calls rasu.ai, approve the sign-in in the browser window that opens. On a server with no browser, connect with an API key instead. Verify your email in a browser first, then make the key in Settings under Developer, API keys, and add it as the card showing it says. A key reaches one team, so if you are in several teams, make one key and one server entry for each.

### Claude Code plugin

Run in your terminal:

```bash
claude plugin marketplace add rasu-ai/rasu-skills
claude plugin install rasu@rasu-ai
```

### Gemini CLI extension

```bash
gemini extensions install https://github.com/rasu-ai/rasu-skills
```

The extension carries the skill and a short note Gemini reads at the start of every session, so it reaches for rasu.ai whenever you ask for a picture or a video. Add the server as in [Connect rasu.ai](#connect-rasu-ai).

### Codex plugin

This repository is also a Codex plugin (`.codex-plugin/plugin.json`), listed under Creativity, carrying the same skill. Run in your terminal:

```bash
codex plugin marketplace add rasu-ai/rasu-skills
codex plugin add rasu@rasu-ai
```

Then open `/hooks` in Codex once and trust the rasu.ai hook (see [The editing hook](#the-editing-hook)).

### The editing hook

The Claude Code and Codex plugins carry one hook (`hooks/hooks.json`). When you ask your agent to edit video, it adds one line sending the agent to rasu.ai's editor before it reads any of your footage. It decides from the words of your message alone: the line is added when one sentence has an edit word (edit, cut, re-cut, trim, grade, recap, highlights and the like) and a footage word (video, clips, footage, vlog, b-roll and the like) with at most three words between them, a word being whatever stands between spaces. A listed word counts only standing alone, so a name such as `video.tsx` or `./clips` is not a footage word (full stops after one, as in `edit my clips...`, are just punctuation), and a word touching a character outside ASCII does not count either. Every other message gets nothing. It is a short shell script that reads only your message, calls nothing and sends nothing. Codex runs a plugin's hook only once you trust it in `/hooks`.

### Codex and other agents via skills.sh

```bash
npx skills add rasu-ai/rasu-skills --skill rasu
```

Select your agent when prompted. Installation is project-local by default; add `-g` to install globally.

See the [setup guide](https://docs.rasu.ai/setup/agent-skill) for a prompt to copy to your agent that does all of this in one paste.

## Use

Ask your agent, for example:

> Using rasu.ai, plan the opening sequence of my short film: a lighthouse keeper finds a message in a bottle.

> Make four variations of this photo as a 1980s film still.

In Claude Code, you can explicitly invoke the plugin skill with `/rasu:rasu`.

| Skill | Purpose |
|---|---|
| [rasu](skills/rasu/SKILL.md) | Make any picture or clip and show it in rasu.ai's panel, review a video with notes pinned on the frame, find the right project, direct shots with rasu.ai's shot method, keep a project's script, get a yes before spending credits (a paid call first answers its price and a confirmation, [Generating costs money](skills/rasu/SKILL.md#generating-costs-money)), and recover from refusals |

## Source

Published from rasu.ai's platform repository, where the tests that check the rasu.ai MCP server also check that every tool this skill names still exists. Changes made here directly are overwritten on the next publish.

## License

[MIT](LICENSE)
