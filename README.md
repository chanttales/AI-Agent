# AI Agent workspace

A starting point for repositories where coding agents (Claude Code, Codex, Cursor and others that read `AGENTS.md`) do part of the work. It holds the instructions agents read, a script that catches filler wording, a review skill, and the research those rules come from.

The aim is narrow: keep agent output from turning into slop, meaning text, UI or code that looks finished but says nothing specific about the project it is in.

## What is in this repo

| Path | What it is |
| --- | --- |
| `AGENTS.md` | Short rules every agent reads before working. Read by Codex, Cursor and others directly. |
| `CLAUDE.md` | Imports `AGENTS.md` for Claude Code. |
| `docs/research/ai-slop.md` | What the sources say about slop and which rules follow from it. |
| `scripts/slop-check.sh` | Fails when a file contains a pattern from `scripts/slop-patterns.txt`. |
| `scripts/slop-patterns.txt` | The banned wording, one extended regex per line. |
| `tests/slop-check.test.sh` | Checks that the script flags bad text and passes clean text. |
| `.claude/skills/slop-review/` | A review checklist Claude Code can run on a diff or document. |
| `.claude/settings.json` | Runs `slop-check.sh` after every agent edit and feeds hits back to the agent. |

## Use it in a project

Copy the files into the project root, then edit `AGENTS.md`: replace the "Project" section with what the project is, where things live, and the commands that prove a change works. Keep the file short; the research notes explain why.

```bash
scripts/slop-check.sh
```

```bash
tests/slop-check.test.sh
```

## Limits

- `slop-check.sh` matches wording only. It cannot tell whether a number is invented or a button does nothing; the review skill asks those questions, and a person has to answer them.
- The pattern list is English. Add patterns for other languages to `scripts/slop-patterns.txt`.
- A pattern match is a reason to reread the line, not proof it was machine-written.
