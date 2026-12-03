# nvim-config — Roadmap

Status: `todo` → `draft` (being discussed) → `spec` (spec agreed) → `building` → `done`.
**`done` is set only by the user** after checking. The agent moves items up to `building`
and reports that the work is ready to check.

## Milestones

| # | Feature | Spec | Status |
|---|---|---|---|
| 1 | Neovim setup (terminal, base config, Claude Code flow) | [spec](spec-neovim-setup.md) | building |

## Backlog

| Item | Kind | Notes |
|---|---|---|

## Log

| Date | Item | Notes |
|---|---|---|
| 2026-11-30 | Neovim setup (built, awaiting user check) | LazyVim starter + 9 extras in `lazyvim.json` (incl. `ui.smear-cursor`); neo-tree only for `<leader>ge`; plugin specs for claudecode (`provider = "none"`), codediff (`<leader>gv/gH/gR`, later removed for overlapping neo-tree `<leader>ge`), tokyonight transparent, vtsls formatting off, Tailwind root without `.git`; `:Tutor` re-enabled; README + CHEATSHEET. Tools: neovim via brew, rg/fd/lazygit from GitHub release binaries (no bottles on macOS 14), tree-sitter CLI linked from Mason. Verified headless: clean start, `:checkhealth lazyvim` only the `fzf` warning, Prettier formats only in Prettier repos, Tailwind LSP only in Tailwind repos. Not yet checked: interactive UI, Claude `/ide`, iTerm2 settings |
| 2026-11-30 | Terminal look (iterated with the user) | Split panes replaced by two full-size tabs. Ghostty and WezTerm tried and uninstalled; back to iTerm2 with a Dynamic Profile (Tokyo Night Moon, font 13, background image with a baked-in dark panel, margins 136/64, native full screen, tab bar hidden in full screen). User likes the look. Still unchecked: Claude `/ide` across tabs + diff accept, CodeDiff/lazygit UI |
| 2026-11-30 | Markdown view + lint noise | `lua/plugins/markdown.lua`: render-markdown off by default (`<leader>um` still toggles), `<leader>mp` opens `:RenderMarkdown preview` (raw left, rendered right, synced). Revised 2026-12-01: render-markdown disabled entirely (user disliked the split and the in-buffer rendering); preview is the browser via markdown-preview.nvim `<leader>cp` from the `lang.markdown` extra. markdownlint now only runs where the repo has a markdownlint config (a README in `id-bcp-core-service` showed 77 MD030 diagnostics and would have been rewritten on save). `.markdownlint.yaml` disables MD013/MD060, passed via `--config` to nvim-lint and the conform formatter. Verified headless: split renders only the preview buffer, CHEATSHEET.md has 0 lint issues. Not yet checked: interactive feel |
| 2026-12-03 | Editor readability + review diffs | iTerm2 font 12, `Blend` 0.6; absolute line numbers; inlay hints off; tokyonight keywords not italic, dim scope line, diff colors at 0.4; `<leader>gv` toggles gitsigns line + word highlights; lazygit float on a solid background; `lazygit/config.yml` (delta renderer) symlinked into lazygit's config dir. Verified headless: clean start, options/highlights/keymap applied. Not yet checked: delta install (blocked for the agent, user runs it), interactive look in iTerm2 |
