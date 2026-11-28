# Building and running

Naming files builds **only those files**. Naming a folder builds the whole package.

| Command | Compiles | Binary name |
|---|---|---|
| `go build main.go` | only `main.go` | `main` |
| `go build main.go root.go` | both | `main` |
| `go build` (inside the folder) | the whole package | folder name |

If `main.go` calls a function from `root.go`, `go build main.go` fails with `undefined`.

From the repo root: `go run ./ch1/ex1.1 a b`. Folder paths need a `go.mod` (`go mod init gopl`, already done here), which replaces the book's GOPATH setup.

Book: §2.6, §10.7.3.
