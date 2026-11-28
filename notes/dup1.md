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

Book: §1.3.
