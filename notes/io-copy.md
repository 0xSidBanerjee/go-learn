# io.Copy: streaming versus reading everything

- `io.ReadAll` pulls the **whole** response into memory, then you print it.
- `io.Copy(dst, src)` moves data from `src` to `dst` **in chunks** until the source ends, so memory use stays small even for a huge response.

`go doc io.Copy` shows the signature:

```go
func Copy(dst Writer, src Reader) (written int64, err error)
```

- It returns two values, and the error must be checked.
- Reaching the end of the input is **not** an error: a successful copy returns `nil`.
- `os.Stdout` can be the destination and `resp.Body` the source; why both fit is the topic of interfaces (§7).

Book: §1.5 (Ex 1.7); `go doc io.Copy`.
