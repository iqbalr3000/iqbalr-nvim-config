# Cheatsheet

`<leader>` is **Space**. Press Space and wait: which-key lists everything that follows.
`<leader>sk` searches all keymaps. Day one: run `:Tutor`.

## Basics

| Key | Does |
|---|---|
| `i` / `Esc` | Insert mode / back to Normal mode |
| `h j k l` | Left, down, up, right |
| `w` / `b` | Next / previous word |
| `gg` / `G` | Top / bottom of file |
| `u` / `Ctrl+r` | Undo / redo |
| `dd` / `yy` / `p` | Delete line / copy line / paste |
| `v` / `V` | Select characters / select lines |
| `Ctrl+s` | Save |
| `<leader>qq` | Quit everything |

## Finding things

| Key | Does |
|---|---|
| `<leader><leader>` or `<leader>ff` | Find file |
| `<leader>/` | Search text in the project |
| `<leader>fr` | Recent files |
| `<leader>,` | Open buffers (files you have open) |
| `<leader>e` / `<leader>E` | File explorer at project root / at the folder nvim was opened in (same folder when opened from the repo root) |
| `Shift+h` / `Shift+l` | Previous / next buffer |
| `<leader>bd` | Close current buffer |

## Code (LSP)

| Key | Does |
|---|---|
| `gd` | Go to definition |
| `gr` | References |
| `K` | Hover docs / type |
| `<leader>ca` | Code action (quick fix, add import) |
| `<leader>cr` | Rename symbol |
| `<leader>co` | Organize imports |
| `]d` / `[d` | Next / previous diagnostic |
| `<leader>xx` | All diagnostics (Trouble) |
| `<leader>cf` | Format file |
| `<leader>cp` | Markdown preview in the browser (toggle) |

## Claude Code

Start `nvim` in one tab, then in the Claude tab type `/ide`.

| Key | Does |
|---|---|
| `<leader>as` (visual) | Send selection to Claude |
| `<leader>ab` | Add current file to Claude's context |
| `<leader>aa` / `:w` | Accept Claude's proposed diff |
| `<leader>ad` | Reject Claude's proposed diff |

`<leader>ac`, `<leader>af`, `<leader>ar`, `<leader>aC` open Claude *inside* Neovim. This
setup runs Claude in its own tab, so they don't apply.

## Reviewing changes

| Key | Does |
|---|---|
| `<leader>ge` | Explorer showing only changed files (neo-tree git status) |
| `<leader>gs` | Changed files in a picker with diff preview |
| `<leader>gf` / `<leader>gl` | File history / repo history (picker) |
| `<leader>gg` | lazygit: stage, commit, push (diffs rendered by delta) |
| `<leader>gv` | Toggle review highlights: changed lines and changed words colored in the file |
| `]h` / `[h` | Next / previous changed hunk in the file |
| `<leader>ghp` | Preview hunk |
| `<leader>ghs` / `<leader>ghr` | Stage / reset hunk |
| `<leader>ghb` | Blame line (who changed it, in a popup) |
| `<leader>gb` | Git log of the current line (picker) |

## Windows and tabs

| Key | Does |
|---|---|
| `<leader>e` | Toggle the file list on the left |
| `<leader>\|` / `<leader>-` | Split Neovim right / below |
| `Ctrl+h j k l` | Move between Neovim windows (file list ↔ file) |
| `<leader>wd` | Close window |
| `Cmd+T` | New iTerm2 tab |
| `Cmd+1` / `Cmd+2` | Claude tab / Neovim tab |
| `Cmd+Enter` | iTerm2 full screen, on its own Space |
