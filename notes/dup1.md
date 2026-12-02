# dup1: finding duplicate lines

Reads lines from standard input and, when input ends (Ctrl-D), prints each line seen **more than once** with its count.

1. Make a map from line to times seen.
2. For each line, add 1 to its count.
3. Print the entries with a count above 1.

Input `apple`, `banana`, `apple`, `cherry` prints:

```
2	apple
```

- `input.Scan()` reads the next line and returns false when there is none; `input.Text()` returns the line without its newline.
- With several duplicates, output order can differ between runs.

## The reading loop

```go
counts := make(map[string]int)         // empty map: line -> count
input := bufio.NewScanner(os.Stdin)    // a reader; nothing is read yet
for input.Scan() {                     // read one line; false when input ends
    counts[input.Text()]++             // add 1 to that line's count
}
```

- `for condition { }` is Go's `while` loop.
- The last line is short for:

```go
line := input.Text()
counts[line] = counts[line] + 1        // a new line starts from 0
```

| Line typed | `counts` afterwards |
|---|---|
| `hi` | hi: 1 |
| `bye` | hi: 1, bye: 1 |
| `hi` | hi: 2, bye: 1 |

Book: §1.2 (loop forms), §1.3.
