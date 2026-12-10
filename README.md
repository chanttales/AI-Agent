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
| `scripts/install.sh` | Copies the workspace into another project without overwriting its files. |
| `scripts/slop-hook.sh` | Claude Code hook: runs `slop-check.sh` on the one file an `Edit` or `Write` changed. |
| `scripts/slop-patterns.txt` | The banned wording, one extended regex per line. |
| `tests/` | `run.sh` runs every `*.test.sh`: slop-check flags slop, passes clean text and skips quoted patterns; the hook reacts only to slop; every pattern is a valid regex that leaves clean text alone; `install.sh` copies a runnable workspace and never overwrites. |
| `.claude/skills/slop-review/` | A review checklist Claude Code can run on a diff or document. |
| `.claude/settings.json` | Wires `slop-hook.sh` to every Claude Code `Edit` and `Write`; hits go back to Claude to rewrite. |

## Use it in a project

Install into an existing project. Files that already exist there are listed and left alone, so merge those by hand:

```bash
scripts/install.sh ../your-project
```

Then edit `AGENTS.md` in that project: replace the "Project" section with what the project is, where things live, and the commands that prove a change works. Keep the file short; the research notes explain why.

## Check this repo

The same two commands run in GitHub Actions on every push and pull request (`.github/workflows/check.yml`).

```bash
scripts/slop-check.sh
```

```bash
tests/run.sh
```

## Limits

- `slop-check.sh` matches wording only. It cannot tell whether a number is invented or a button does nothing; the review skill asks those questions and checks them against the code.
- The pattern list is English. Add patterns for other languages to `scripts/slop-patterns.txt`.
- The hook checks only the file just edited, so old hits elsewhere stay until you run `scripts/slop-check.sh` on the whole repo.
- Other agents get the rules from `AGENTS.md` but not the hook; for them the CI job is the check. `install.sh` does not copy the workflow, so add the `slop-check.sh` step to the target project's own CI.
- A pattern match is a reason to reread the line, not proof it was machine-written.

## License

MIT, see `LICENSE`.
