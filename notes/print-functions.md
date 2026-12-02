# Print function names

The ending of a name tells you how it treats its arguments.

| Ending | Behaviour | Examples |
|---|---|---|
| `f` | first string is a format; verbs like `%d` are filled in | `Printf`, `Fprintf` |
| `ln` | default formats, spaces between values, newline added | `Println`, `Fprintln` |
| neither | default formats; `%` verbs are **not** interpreted | `Print`, `Fprint` |

A leading `F` means "write to the destination given first", such as `os.Stderr`.

```go
fmt.Print("%d apples", 3)    // prints the %d literally, then 3
fmt.Printf("%d apples", 3)   // 3 apples
```

`go vet` reports a formatting directive passed to a function that ignores it.

Book: §1.3.
