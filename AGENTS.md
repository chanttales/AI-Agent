# Working in this repository

## Project

This repo is a workspace template for coding agents. When you copy it into a real project, replace this section with: what the project does in two sentences, where the main code lives, and the commands below.

## Before you say a change is done

```bash
scripts/slop-check.sh
```

Then run the project's own tests and build. In this template repo that is:

```bash
tests/run.sh
```

After `scripts/install.sh`, replace that block with the target project's commands.

## How to write here

Do these. Each one replaces a habit that produced slop; the reasons are in `docs/research/ai-slop.md`.

- Write sentences that could only be about this project. Name the function, the file, the number.
- Take every number from a test, a seed script or real data. If you do not have one, write `(fill in)`.
- Add a button, link or form only when code behind it handles the action.
- State limits in one plain line each.
- Use commas, colons or full stops where you would reach for an em dash.
- Keep code as small as the problem: inline single-use helpers, handle only states that can occur, comment only why.
- When `slop-check.sh` flags a line, rewrite it with something specific instead of swapping in a synonym.

## Commits

One logical change per commit, subject line only, imperative ("Add", "Fix"), no body.
