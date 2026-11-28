---
name: doubt
description: Use when Sid asks a conceptual doubt about Go or its tooling (how something works, why an error happens, what the convention is). Gives a short, clear explanation and then what gopl says. Not for stating exercises (/ex) or reviewing code.
argument-hint: <your doubt>
model: sonnet
effort: medium
allowed-tools: Read, Grep, Edit(notes/**), Bash(pdftotext:*), Bash(grep:*)
---

Answer this doubt (if empty, use the one in Sid's latest message): $ARGUMENTS

## Answer in this order

1. **The idea**: as lucid and as short as possible. Name the misconception if there is one. Use a tiny example or directory tree only if it saves words.
2. **What the book says**: the gist in 2-4 bullets, each with a section number.
3. **Do this**: one line, only if there is a practical next step.

## Save a note

After working out the answer, save it under `notes/<topic>.md` (update the note if one exists) and add new notes to `notes/README.md`. Keep it short: the idea, one example, the book's section numbers. Own words, no exercise solutions. End your reply with the note's path.

## Rules

- Search the book PDF in the repo root: `pdftotext -layout *.pdf - | grep -n -i -A8 '<term>'`. If it says nothing, or the search fails, say so. Never attribute something to the book from memory.
- If modern Go differs from the 2015 book, add one short footnote.
- Mention a later chapter only as a pointer; do not teach it.
- `AGENTS.md` still applies: no exercise solutions, and follow its hint ladder.
