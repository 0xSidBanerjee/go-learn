# Integer to string

Converting an integer with `string(...)` treats it as a **Unicode code point**, not as digits.

```go
string(65)         // "A"
strconv.Itoa(65)   // "65"
```

Small numbers become invisible control characters. `go vet` and the editor warn about this.

Getting digits is formatting: `strconv.Itoa` or `fmt.Sprintf`. To only print a number, `fmt.Println` or `fmt.Printf` with `%d` is enough.

Book: §3.5.3, §3.5.5.
