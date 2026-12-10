# AI Agent workspace

A starting point for repositories where coding agents do part of the work: Codex, Cursor and other tools that read `AGENTS.md`, and Claude Code through `CLAUDE.md`. It holds the instructions agents read, a script that catches filler wording, a review skill, and the research those rules come from.

The aim is narrow: keep agent output from turning into slop, meaning text, UI or code that looks finished but says nothing specific about the project it is in.

## What is in this repo

| Path | What it is |
| --- | --- |
| `AGENTS.md` | The rules agents read before working, under 40 lines. |
| `CLAUDE.md` | Imports `AGENTS.md` for Claude Code. |
| `docs/research/ai-slop.md` | What the sources say about slop and which rules follow from it. |
| `scripts/slop-check.sh` | Fails when a `.md`, `.txt`, `.sh`, `.py`, `.js`, `.ts`, `.tsx`, `.go` or `.html` file matches a pattern from `scripts/slop-patterns.txt`. Skips `docs/research/`, test fixtures, the pattern list and skill files, which quote the patterns on purpose. |
| `scripts/slop-patterns.txt` | The banned wording, one extended regex per line. |
| `tests/slop-check.test.sh` | Checks that the script flags bad text and passes clean text. |
| `.claude/skills/slop-review/` | A review checklist Claude Code can run on a diff or document. |
| `.claude/settings.json` | Runs `slop-check.sh` after each Claude Code `Edit` or `Write` and feeds any hit back to Claude. |

## Use it in a project

Copy the files into the project root, then edit `AGENTS.md`: replace the "Project" section with what the project is, where things live, and the commands that prove a change works. Keep the file short; the research notes explain why.

```bash
scripts/slop-check.sh
```

```bash
tests/slop-check.test.sh
```

## Limits

- `slop-check.sh` matches wording only. It cannot tell whether a number is invented or a button does nothing; the review skill asks those questions and checks them against the code.
- The pattern list is English. Add patterns for other languages to `scripts/slop-patterns.txt`.
- The hook scans the whole repo, not only the edited file. In an existing project, run `scripts/slop-check.sh` once and clear its hits first, or every edit will report them.
- Other agents get the rules from `AGENTS.md` but not the hook; run `scripts/slop-check.sh` in their workflow or CI.
- A pattern match is a reason to reread the line, not proof it was machine-written.
