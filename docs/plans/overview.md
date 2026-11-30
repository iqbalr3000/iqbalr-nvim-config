# nvim-config — Overview

Personal Neovim config (LazyVim) for coding on an 8 GB M1 without VS Code. Neovim runs
next to a standalone Claude Code session, each in its own tab of one iTerm2 window,
linked through claudecode.nvim. Written for someone new to Neovim: few custom files, defaults first.

## Stack

- Editor / config: Neovim + LazyVim (lazy.nvim, Lua)
- Tools: ripgrep, fd, lazygit, Mason-managed language servers and formatters
- Terminal: iTerm2 (Dynamic Profile in `iterm2/tokyonight-moon.json`), two tabs per project

## Documents

- Per-feature specs: `docs/plans/spec-<feature>.md`
- Status and log: `docs/plans/roadmap.md`
