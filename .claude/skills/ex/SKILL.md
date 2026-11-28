---
name: ex
description: State a gopl exercise or problem as the book words it, with no hints or solution. Usage /ex 1.3
argument-hint: <exercise number, e.g. 1.3>
model: haiku
effort: medium
disable-model-invocation: true
allowed-tools: Read, Grep, Bash(pdftotext:*), Bash(grep:*)
---

State this exercise or problem from *The Go Programming Language*: $ARGUMENTS

If no number or name was given, use the first exercise marked `[~]` or `[ ]` under the current focus in `PROGRESS.md`.

## Where the wording comes from

1. The book PDF in the repo root is the source of truth. Search it:
   `pdftotext -layout *.pdf - | grep -A15 'Exercise 1\.3:'`
   (substitute the requested number, and raise `-A` if the text is cut off).
2. Quote the exercise in full and stop where it ends. Rejoin words hyphenated across lines and drop page headers.
3. If `pdftotext` is missing or the search finds nothing, say so, give only the label from `PROGRESS.md`, and mark it as possibly truncated. Never fill in wording from memory.

## Output

- The exercise number, the section it belongs to, and the wording.
- If the exercise refers to a program or section, name it in one line.
- Nothing else: no hints, approach, code or solution. `AGENTS.md` still applies.
