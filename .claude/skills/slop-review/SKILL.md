---
name: slop-review
description: Review a diff, document, UI screen or pitch text for AI slop before it is committed or submitted. Use when asked to review, polish or "check for slop", and before editing README.md or docs/.
---

# Slop review

Run `scripts/slop-check.sh` on the target first and fix every line it prints. Then read the target against the questions below. The reasons for each are in `docs/research/ai-slop.md`.

1. **Specific?** Could each sentence be pasted into another project's README unchanged? If so, rewrite it with a name, a number or a function from this repo, or delete it.
2. **Sourced?** For every figure, find where it comes from in the code, a test, a seed script or real data. If there is no source, replace it with `(fill in)`.
3. **True?** For every claim about behaviour, open the code that does it. Claims stronger than the code (fewest, always, instant, secure) get cut down to what the code guarantees.
4. **Real?** For every button, link and form, name the code that handles it. Cut anything without one.
5. **Honest about limits?** Is anything the project cannot do implied to work? Add it to the limits list.
6. **Code the size of the problem?** Look for helpers with one caller, error handling for unreachable states, comments that restate the code, and new files that could have been a few lines in an existing one.
7. **Formatting earns its place?** Lists for things that are lists, bold for terms a reader scans for, no emoji, no heading over a single paragraph.

Report each finding as `file:line`, what is wrong, the evidence from the code, and the replacement text. If nothing is wrong, say so in one line.
