# Go completion in Neovim

Suggestions come from `gopls`, Go's language server (names from code and packages, not AI). Needs Neovim 0.11 or later.

Inside the `LspAttach` callback of the LSP config:

```lua
local client = vim.lsp.get_client_by_id(ev.data.client_id)
if client and client.name == "gopls" then
  vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
end
```

The menu opens after `.` (for example `os.`).

| Keys | Action |
|---|---|
| `Ctrl-x Ctrl-o` | request suggestions |
| `Ctrl-n` / `Ctrl-p` | move |
| `Ctrl-y` / `Ctrl-e` | accept / dismiss |
