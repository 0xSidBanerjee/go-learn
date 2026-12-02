# A minimal web server (server1)

```go
http.HandleFunc("/", handler)
log.Fatal(http.ListenAndServe("localhost:8080", nil))

func handler(w http.ResponseWriter, r *http.Request) {
    fmt.Fprintf(w, "URL Path = %q\n", r.URL.Path)
}
```

- **`HandleFunc(path, f)`**: requests for `path` call `f`. `"/"` matches every path.
- **`ListenAndServe(addr, handler)`**: starts listening and **blocks forever**. It returns only when it fails, for example when the port is taken. Passing `nil` as the second argument means "use the table that `HandleFunc` filled in".
- **`log.Fatal(...)`**: runs only on failure. It prints the error with a timestamp and exits with status 1.

```
2026/12/02 10:54:45 listen tcp 127.0.0.1:18080: bind: address already in use
```

## The handler's two parameters
- **`w http.ResponseWriter`**: where the reply goes. Whatever is written to `w` is sent back to the client. It is an interface, meaning "something you can write to" (§7).
- **`r *http.Request`**: the incoming request, with fields such as `r.URL.Path`. It is a pointer because function arguments are copied, and `Request` is a large struct, so passing its address avoids a copy. Pointers are not only for modifying values (§6.2). The handler signature is also fixed by the library.

## Printf versus Fprintf
- `Printf(...)` is `Fprintf(os.Stdout, ...)`: it always writes to standard output.
- `Fprintf(dest, ...)` writes to a destination you choose: `os.Stdout`, `os.Stderr`, or `w`.
- In a handler, `Printf` would print in the **server's terminal** and the browser would get an empty reply.

## %q versus %s
`%q` prints a quoted string with special characters escaped, so odd input stays visible.

| Request path | `%s` shows | `%q` shows |
|---|---|---|
| `/hello` | `/hello` | `"/hello"` |
| `/hi` newline `there` | two lines | `"/hi\nthere"` |

Book: §1.7 (server1), §1.3 (verbs), §6.2 (pointers), §7.7 (handlers in depth).
