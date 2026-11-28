# Maps and make

A **map** is a lookup table from key to value, such as line to count. It answers "have I seen this, and how often?" without searching every earlier item.

`make` builds the actual empty table.

```go
var a map[string]int        // nil: reading works, a["x"]++ panics
b := make(map[string]int)   // ready: b["x"]++ gives 1
```

- A missing key reads as the value type's zero value.
- Looping with `range` has no fixed order.
- A map passed to a function is **the same map**: changes are visible to the caller.
- Values can be of any type.

Book: §1.3 (basics), §4.3 (in depth).
