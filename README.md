# go-learn

My workspace for *The Go Programming Language* (Donovan & Kernighan), with Claude Code set up as a mentor.

| Path | What it is |
|---|---|
| `AGENTS.md`, `CLAUDE.md` | rules the coding agent follows |
| `.claude/skills/` | `/ex`, `/doubt`, `/progress` |
| `PROGRESS.md` | status tracker |
| `notes/` | short notes on ideas and doubts |
| `ch*/` | my code, one folder per program or exercise |

## Setup on a new machine (Fedora)

```sh
sudo dnf install git golang poppler-utils neovim
git clone https://github.com/0xSidBanerjee/go-learn.git
cd go-learn
```

1. Install Claude Code and sign in.
2. Copy your own copy of the book PDF into the repo root. Keep it the only PDF there. It is not in this repo.
3. If `go run ./ch1/ex1.2` reports that Go is older than `go.mod` requires, run `go env -w GOTOOLCHAIN=auto`.
4. Run `claude`, then try `/progress` and `/ex 1.4`.

Editor setup is separate: see [notes/editor-completion.md](notes/editor-completion.md).

## Keeping machines in sync

Run `git pull` before a session. Commit and push after it.
