---
name: progress
description: Show how far Sid has come through the book, counted from PROGRESS.md. Usage /progress
model: haiku
effort: low
disable-model-invocation: true
allowed-tools: Bash(awk:*)
---

Run this from the repo root and report its numbers. Do not count or calculate by hand:

`awk -f .claude/skills/progress/count.awk PROGRESS.md`

## Output

1. Headline: exercises done / total, with the percentage and a 20-character bar such as `[██░░░░░░░░░░░░░░░░░░]` (one block per 5%, rounded down).
2. One line for example programs.
3. A table of only the current chapter and any chapter with something done.
4. The current focus, in one line.

Keep it short. Do not edit any file. If the command fails, show the error instead of estimating.
