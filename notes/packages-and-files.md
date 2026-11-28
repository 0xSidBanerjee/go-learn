# Packages and files

- **One folder holds one package.** Every `.go` file in it starts with the same `package` line (test files have an exception).
- **File names are independent of package names.**
- A program is `package main` with exactly **one** `func main`.
- Files in a package see each other's package-level names, so those names must be unique.

```
commands/
  main.go       package main   <- has func main()
  helpers.go    package main   <- other functions only
```

Two programs need two folders.

| Error | Cause |
|---|---|
| `main redeclared in this block` | two `func main` in one folder |
| `found packages main and ...` | different package lines in one folder |

## Convention used in this repo

```
ch1/echo1/main.go            program
ch1/ex1.1/main.go            exercise
ch2/tempconv/tempconv.go     library: package name matches the folder
```

Book: §1.1, §2.6, §10.3, §10.6.
