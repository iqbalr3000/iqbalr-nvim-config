---
status: built
updated: 2026-11-30
related: [overview.md, roadmap.md]
---

# Spec — Neovim setup

## Goal

Replace VS Code with Neovim (LazyVim) on an 8 GB M1, so coding happens in one iTerm2
window with two full-size tabs: Claude Code in one, Neovim in the other. Claude Code keeps working
the way it does now, as a standalone CLI, and gains a link to the editor (current
file/selection, diffs opened in Neovim). The setup is aimed at a Neovim beginner: keys
are discoverable through which-key, custom code is kept to a few small files, and a
committed lockfile makes a broken update easy to roll back.

## Background

- **Machine:** Apple M1, 8 GB RAM. Installed: iTerm2, VS Code, tmux (no config), git,
  node v24 (nvm), Claude Code 2.1.332. Missing: nvim, fd, lazygit, a real ripgrep
  (`rg` is currently a Claude Code shell shim), a Nerd Font. No `~/.config/nvim` yet.
- **Current flow:** two apps while coding: VS Code for editing, and a separate terminal
  running Claude Code standalone. The user prefers Claude Code in a plain terminal
  because it reads more clearly.
- **Stack:** nearly every project under `~/Documents/Development` is Node/TypeScript.
  Scan of `package.json` files: TypeScript 42, ESLint 44, Prettier 24, React 21,
  Tailwind 16, Next 11, Biome 4, oxlint 2; 63 Docker files. The TS language server
  costs the same RAM in any editor; the saving comes from dropping Electron.
- **Blog** (devas.life, 2026-11-04, craftzdog): moved off LazyVim because heavy
  customization broke on updates, rebuilt from scratch on Neovim 0.12 built-ins. Uses
  Neovim mainly to review agent output, with Claude Code in a separate terminal split
  (not `:terminal`, which `:restart` kills). Review loop: lazygit → codediff → mini.diff.
  Not aimed at beginners; used here for the workflow, not the config.
- **zero-nvim** (friend, github.com/TzeroOcne/zero-nvim): lazy.nvim, ~60 plugin specs,
  ~1.2k lines of custom Lua. Built for Windows (`vim.o.shell = "cmd.exe"` in
  `lua/config/lazy.lua`, named pipes, `pipekiller.dll`). AI via Copilot/Codeium, no
  Claude Code. Reference only; not usable as-is on macOS.
- **claudecode.nvim** (coder): LazyVim ships it as the extra `ai.claudecode`
  (`lua/lazyvim/plugins/extras/ai/claudecode.lua`). Keys: `<leader>as` send selection,
  `<leader>ab` add current buffer, `<leader>aa` / `<leader>ad` accept / deny a diff
  (`:w` on the proposal also accepts). With `provider = "none"` the in-editor terminal
  keys (`<leader>ac`, `:ClaudeCodeSendText`) do nothing. The plugin writes
  `~/.claude/ide/<port>.lock`, and Claude connects to it with `/ide`.

## Decisions

| Topic | Decision | Why |
|---|---|---|
| Target shape | One terminal window, two full-size tabs per project: tab 1 `claude`, tab 2 `nvim` (file explorer `<leader>e` on the left). Switch with `Cmd+1` / `Cmd+2`. No splits. Revised after trying the split: the original was a 50/50 split (`Cmd+D`) | User found the split cramped and unclear, the same reason they never used Claude inside VS Code. Still one app, so the RAM saving from dropping VS Code stays. Trade-off: Claude's diffs open in the Neovim tab, so accepting one means switching to `Cmd+2` |
| Agent placement | Claude Code runs standalone in its own terminal tab, not inside Neovim's `:terminal` | User finds it clearer in a plain terminal; matches the blog's flow |
| Claude inside Neovim (considered) | Rejected for now: LazyVim's `Ctrl+/` terminal or claudecode.nvim's built-in terminal | The nested terminal renders less smoothly, `Esc` is contested between Neovim and Claude (interrupt / rewind vs leaving terminal mode), and quitting or restarting Neovim kills the session. Can be tried later by changing `terminal.provider` |
| Terminal | iTerm2, styled by a Dynamic Profile kept in the repo at `iterm2/tokyonight-moon.json`, symlinked into `~/Library/Application Support/iTerm2/DynamicProfiles/`: profile "Tokyo Night Moon" (GUID `B7D4C689-F00A-4E56-92DD-493BA13ECC8E`, colors from tokyonight.nvim's `extras/iterm/tokyonight_moon.itermcolors`), `JetBrainsMonoNF-Regular 13`, left Option sends Esc+, normal window style (with title bar). Set as default with `defaults write com.googlecode.iterm2 "Default Bookmark Guid"`. Background: the illustration is drawn by iTerm2 itself, not seen through the window: `"Background Image Location"` (the user's file, kept outside the repo, so the path is absolute and machine-specific), `"Background Image Mode": 2` (scale to fill), `"Blend": 0.3` over a prepared copy of the image (`anime-moon-landscape-terminal.jpg`, made with Core Image: light Gaussian blur sigma 2, exposure −0.3 EV, and a sharp-edged panel of #191a2a at 94% opacity baked in behind the text area). Layout in full screen on the 1440×900 screen, measured from a screenshot: panel from 96 pt to 1344 pt horizontally and 36 pt to 864 pt vertically; text inside it at `TerminalMargin = 136`, `TerminalVMargin = 38`, so there is 40 pt of inner padding left/right and 2 pt top/bottom. Image fractions for the panel: left 0.0667, right 0.9333, top 0.0688, bottom 0.9313 (scale-to-fill maps 1 pt to 2.8 px and crops 30 pt off the top and bottom). The tab bar is hidden in full screen (`ShowFullScreenTabBar = false`; tabs still switch with `Cmd+1`/`Cmd+2` and the bar appears when the pointer reaches the top), because with it shown the session area shrinks and the panel no longer lines up. The image stays clear in the margins; the text area is a darker, nearly solid panel. In a smaller window the panel no longer lines up with the margins. Reason: iTerm2 has no blur for background images, and an evenly visible image (even blurred, at blend 0.8–0.85) made text hard to read and tiring over time. The desktop wallpaper keeps the sharp original, `"Transparency": 0`. Full screen is macOS's native mode (`UseLionStyleFullscreen = true`): `Cmd+Enter` or the green button moves iTerm2 to its own Space, where the Dock and menu bar hide by themselves, and the in-window image replaces the black backdrop. The small window stays a normal window. Margins `TerminalMargin = 136`, `TerminalVMargin = 38` (global prefs), so the image frames the panel and the panel frames the text. `ExtendBackgroundColorIntoMargins = false` (an iTerm2 experimental setting that defaults to on; advanced settings are stored under their capitalized name): otherwise full-screen apps like Neovim paint their cell colors (e.g. the explorer's cursorline) into the margins, past the panel. Dock and menu bar keep their default (always shown) everywhere else. Trade-off accepted: in full screen the image shows evenly behind text and margins; there is no clearer border around a box. Tried and reverted on the way here: a translucent window showing the desktop wallpaper (black in native full screen; needed non-native full screen), a centered box via a `center` script with a `~/.zshrc` hook, a no-title-bar window style, a dedicated desktop plus system-wide Dock and menu bar auto-hide (macOS can't hide the Dock on one desktop only). Animated wallpapers were considered and deferred: a third-party app (e.g. Plash) keeps the GPU and a few hundred MB of RAM busy, against the RAM goal. No tmux. Ghostty and WezTerm were both tried and uninstalled | User tried Ghostty and WezTerm and came back to iTerm2, the terminal they already know. The same look (Tokyo Night Moon, translucent blur, margins) is reproducible in iTerm2, and keeping it as a file means it is versioned with the rest. Previous default profile GUID was `61D82C2D-1DAD-45CB-918C-30C6C71DDC54` (restore it with the same `defaults write` to undo). tmux adds a second learning curve |
| Base config | LazyVim from the official starter, minimal customization: extras + a few small plugin specs, no overrides of LazyVim internals | Works out of the box; which-key shows the keys. The blog's breakage came from heavy customization, not from LazyVim. A from-scratch config later stays possible |
| Claude ↔ Neovim link | Extra `ai.claudecode` with `terminal.provider = "none"`; Claude is started by hand in its own tab and connected with `/ide` | Closest to the current VS Code + Claude experience: Claude sees the current file/selection, edit proposals open as a side-by-side diff in Neovim. The provider override is the only custom piece |
| Reviewing changes | LazyVim defaults (lazygit `<leader>gg`, gitsigns hunks `]h` / `[h` / `<leader>ghp`, snacks `<leader>gs` git status with diff preview, `<leader>gf` / `<leader>gl` file / repo history) + claudecode.nvim diffs + neo-tree `<leader>ge` (see Git explorer). Revised after build: codediff.nvim (`<leader>gv/gH/gR`) was removed | User wants a view like VS Code's Source Control. codediff overlapped with the neo-tree git explorer (both list changed files) and with LazyVim's own history pickers; the user picked `<leader>ge` and asked to drop the overlap. Side-by-side diffs remain for Claude's proposals through claudecode |
| Language support | Extras `lang.typescript` (vtsls), `linting.eslint`, `formatting.prettier`, `lang.tailwind`, `lang.json`, `lang.docker`, `lang.markdown`, plus `vim.g.lazyvim_prettier_needs_config = true` | Matches the project scan. The Prettier guard stops format-on-save from rewriting files in Biome or no-Prettier repos, which would fill review diffs with unrelated changes. Language servers start only for relevant files |
| vtsls never formats | `lua/plugins/vtsls.lua` turns off vtsls's formatting capabilities in `on_init`. Added during build | The Prettier guard alone was not enough: in a Biome repo (`jangka-landingpage`) LazyVim fell back to vtsls as the formatter, so saving would still rewrite files. Turning off vtsls's `format.enable` setting instead made every save error out ("Cannot find provider for documentRangeFormatting"), so the capability is removed instead |
| Tailwind server only in Tailwind repos | `lua/plugins/tailwind.lua` overrides `root_dir` with lspconfig's full upstream logic (config files, Django `theme/static_src/*`, `package.json` listing `tailwindcss`, `mix.lock`/`Gemfile.lock` mentioning tailwind) minus the `.git` fallback. The marker list is built inside the function on every call, because `insert_package_json` appends to the table it is given. Added during build | lspconfig's `.git` fallback (meant for Tailwind v4, which has no config file) started the server in every repo, e.g. `Backend-API-Service`. All 8 v4 repos found list `tailwindcss` in `package.json`, so they still match |
| Left out | Biome extra (4 repos), neotest, AI inline completion (Copilot, Supermaven, Codeium) | Biome and neotest: add when actually needed; tests run through Claude or a terminal. Inline AI: the current VS Code has no such extension (only Claude Code), it would cost a subscription and another language server, and a Tab key that accepts suggestions confuses a beginner. Extras `ai.copilot` / `ai.supermaven` stay available |
| Learning path | Day 1: `:Tutor` (~30 min). Week 1: Neovim for reading and reviewing only (open and search files, accept/deny Claude diffs, lazygit / git explorer). `CHEATSHEET.md` with the keys actually used, grouped by task (~45 keys as built, more than the ~20 first planned; grouping keeps it scannable); which-key for the rest. VS Code stays installed but closed, deadline fallback only. No VS Code-style keymap overrides | The biggest beginner risk is a slow first week and giving up; reviewing is most of the current flow and low-stakes. VS Code keymaps would break "minimal customization" and make LazyVim docs and tutorials not match. Two weeks without opening VS Code means the switch worked |
| Config location | Folder `~/Documents/Development/Personal/nvim-config`, symlinked to `~/.config/nvim`. `lazy-lock.json` and `lazyvim.json` are committed. The user creates the public GitHub repo | Sits with other personal projects and this spec. The lockfile gives a cheap rollback (`git checkout lazy-lock.json` + `:Lazy restore`) when an update breaks things; the README makes a new-laptop setup repeatable |
| Transparent background | tokyonight (LazyVim's default colorscheme) with `transparent = true` and `styles.sidebars` / `styles.floats` = `"transparent"`; the background image / transparency / blur is set in the terminal by the user. Revised after trying it: originally floats and pickers stayed solid, which made the dashboard and explorer look like a different app from the terminal | User wants a background like the friend's setup. That look is two parts: the terminal draws the image, Neovim stops painting its own background. One option covers Neovim; zero-nvim also clears float backgrounds (~15 lines in `lua/config/highlights.lua`), skipped to keep popups readable and the config minimal. A busy image hurts readability during review, so a dark or heavily blurred image works best. The empty border around the content in the friend's full-screen setup is terminal padding, not Neovim: Ghostty `window-padding-x/y`. Revised 2026-12-03: the lazygit float gets a solid background (`LazygitNormal`), because the explorer showed through it and made diffs hard to read; other floats stay transparent |
| Readability | Revised 2026-12-03 after the user found writing and reviewing uncomfortable: iTerm2 font 13 → 12 and `Blend` 0.3 → 0.6 (image dimmer behind text); absolute line numbers; inlay hints off (`<leader>uh` toggles); tokyonight keywords not italic, scope line dimmed to `fg_gutter`, diff backgrounds blended at 0.4 instead of 0.25. Alternatives not taken: a solid background (loses the look the user picked), another colorscheme (the problem was contrast and clutter, not the palette) | The image showed through the code at full strength, and relative numbers, inline type hints, italics and a bright scope line all competed with the code |
| Review highlights in the editor | `lua/plugins/gitsigns.lua`: `<leader>gv` toggles gitsigns `linehl` + `word_diff` together (changed lines get a background, changed words a stronger one). Off by default. Deleted lines are not shown inline: gitsigns' `show_deleted` is deprecated, `<leader>ghp` previews a hunk with its removed lines | Signs in the gutter alone made it unclear what changed. Always-on line highlights would color the buffer while writing code; a toggle keeps writing clean. `<leader>gd` is taken by LazyVim (git diff picker) |
| lazygit diffs | delta as lazygit's diff renderer (`lazygit/config.yml`: `delta --dark --paging=never --line-numbers`), the config symlinked into `~/Library/Application Support/lazygit/`; delta from its GitHub release binary into `~/.local/bin`. Alternatives not taken: delta side-by-side (the lazygit diff panel is too narrow), difftastic (structural diff, little color, less familiar) | lazygit's raw git diff has no line backgrounds, no word highlights and no line numbers. One config file in the repo, so a new machine gets the same view |
| Git explorer | `lua/plugins/neo-tree.lua`: neo-tree loaded only for `<leader>ge` (`:Neotree git_status toggle`), netrw hijack off. The snacks explorer stays on `<leader>e` / `<leader>E`. Added after build. Revised: the `editor.neo-tree` extra was tried first, but it makes neo-tree the main explorer and takes over `<leader>e`, which the user didn't want | User reviews by looking at a tree of only the changed files, without the staged/unstaged split. The snacks explorer can only mark changed files and jump between them (`]g` / `[g`), not filter to them. Trade-off: one more plugin, lazy-loaded on the key |
| Cursor animation | Extra `ui.smear-cursor` with its defaults. Added after build | User wants the smear effect. One line in `lazyvim.json`, removed the same way. With the transparent background the smear may render faint; `transparent_bg_fallback_color` in an override fixes that if it shows up |
| Prerequisites | `brew install neovim` and the `font-jetbrains-mono-nerd-font` cask. ripgrep, fd and lazygit from their GitHub release binaries (`aarch64-apple-darwin` / `darwin_arm64`) into `~/.local/bin`, already on `PATH`. Changed during build: on macOS 14.8.5 Homebrew 7 ships no bottles, so brew built neovim from source and started compiling Rust → LLVM → z3 for ripgrep/fd (hours on 8 GB), stopped by the user. The `tree-sitter` CLI comes from Mason and is linked into `~/.local/bin` (`ln -s ~/.local/share/nvim/mason/bin/tree-sitter ~/.local/bin/tree-sitter`), because Mason only adds its `bin` to `PATH` once it has loaded, and nvim-treesitter needs the CLI before that. Font and Option-as-Alt are set in the iTerm2 Dynamic Profile | ripgrep/fd power LazyVim's search, lazygit powers `<leader>gg`; the current `rg` is only a shell shim. Without a Nerd Font icons render as boxes. Option-as-Alt makes Alt keymaps work |

## Flow

**One-time setup**

1. Install the prerequisites with brew (Neovim ≥ 0.11.2, which LazyVim requires). **(new)**
2. Copy the LazyVim starter files into `nvim-config/` (not its `.git`), keeping the
   existing `docs/plans/`. **(new)**
3. Add the extras, the Prettier guard, and the two plugin specs (see Config files). **(new)**
4. Symlink `~/.config/nvim` → `nvim-config` and `~/Library/Application Support/iTerm2/DynamicProfiles/tokyonight-moon.json` →
   `nvim-config/iterm2/tokyonight-moon.json`; set it as the default profile and set the
   margins with `defaults write`. **(new)**
5. First start (`nvim`): lazy.nvim installs the plugins, Mason installs vtsls,
   eslint-lsp, tailwindcss-language-server, prettier and the other tools the extras ask
   for. `lazy-lock.json` is generated. Then link Mason's `tree-sitter` into
   `~/.local/bin`. **(new)**
6. User runs `git init`, commits, and pushes to a public GitHub repo. **(new)**

**Daily loop**

1. Open iTerm2, `cd` into the project.
2. Tab 1: `claude`. Tab 2 (`Cmd+T`): `nvim`, `<leader>e` for the file list. Back in
   tab 1, `/ide` to connect to that Neovim.
3. Give Claude context from Neovim: select code and `<leader>as`, or `<leader>ab` for
   the whole file. `Cmd+1` / `Cmd+2` switches tabs.
4. Claude proposes an edit → the diff opens in the Neovim tab → `<leader>aa` accept (or
   `:w`), `<leader>ad` deny.
5. Before committing: `<leader>ge` for the tree of changed files, `]h` / `[h` and
   `<leader>ghp` for hunks in the open file, `<leader>gg` (lazygit) to stage and commit.

## Config files

All paths relative to `nvim-config/`. Everything not listed comes unchanged from the
LazyVim starter (`init.lua`, `lua/config/keymaps.lua`, `lua/config/autocmds.lua`,
`stylua.toml`, `.gitignore`, `.neoconf.json`).

The starter's `lua/config/lazy.lua` is kept with one change: `"tutor"` is removed from
`performance.rtp.disabled_plugins`, because the starter turns `:Tutor` off and the
learning path starts with it.

| File | Content |
|---|---|
| `lazyvim.json` | Enabled extras: `ai.claudecode`, `lang.typescript`, `linting.eslint`, `formatting.prettier`, `lang.tailwind`, `lang.json`, `lang.docker`, `lang.markdown`, `ui.smear-cursor` (the format `:LazyExtras` writes) |
| `lua/config/options.lua` | `vim.g.lazyvim_prettier_needs_config = true`, `vim.opt.relativenumber = false` |
| `lua/plugins/inlay-hints.lua` | nvim-lspconfig opts: `inlay_hints = { enabled = false }` |
| `lua/plugins/gitsigns.lua` | Snacks toggle on `<leader>gv` for gitsigns `linehl` + `word_diff` |
| `lua/plugins/lazygit.lua` | snacks `lazygit.win.wo.winhighlight` → `LazygitNormal` (solid background) |
| `lazygit/config.yml` | `git.diffRenderers`: delta, symlinked into `~/Library/Application Support/lazygit/config.yml` |
| `lua/plugins/markdown.lua` | Disables render-markdown.nvim (markdown stays plain text in the buffer; preview opens in the browser with `<leader>cp`), and runs markdownlint-cli2 (lint, and the conform fix-on-save that LazyVim triggers when it reports issues) only when a markdownlint config is found upward from the file, passing that config with `--config`. Same idea as the Prettier guard: other people's repos without markdownlint get no diagnostics and no rewrites on save. This repo's `.markdownlint.yaml` (MD013, MD060 off) still applies here |
| `lua/plugins/neo-tree.lua` | neo-tree spec for `<leader>ge` only (git status tree), lazy-loaded on the key, `filesystem.hijack_netrw_behavior = "disabled"` |
| `lua/plugins/claudecode.lua` | Overrides the extra's opts: `terminal.provider = "none"` |
| `lua/plugins/vtsls.lua` | vtsls `on_init`: `documentFormattingProvider` and `documentRangeFormattingProvider` set to `false` |
| `lua/plugins/tailwind.lua` | tailwindcss `root_dir` without the `.git` fallback |
| `lua/plugins/colorscheme.lua` | `folke/tokyonight.nvim` opts: `transparent = true`, `styles = { keywords = { italic = false }, sidebars = "transparent", floats = "transparent" }`; `on_colors` blends the diff colors at 0.4; `on_highlights` dims `SnacksIndentScope`, adds `LazygitNormal` (solid `bg`) and the gitsigns word-diff groups |
| `iterm2/tokyonight-moon.json` | iTerm2 Dynamic Profile (see the Terminal decision), symlinked into `~/Library/Application Support/iTerm2/DynamicProfiles/` |
| `lazy-lock.json` | Generated on first start, committed |
| `README.md` | What this is; prerequisites (brew lines, Nerd Font cask, release binaries); symlink commands; iTerm2 setup (profile link, `defaults write` for default profile and margins, how to tune transparency, full screen with `Cmd+Enter`); first start; update and rollback (`:Lazy update`, `git checkout lazy-lock.json` + `:Lazy restore`) |
| `CHEATSHEET.md` | Keys grouped by task: move/edit basics, find file / grep / buffers, LSP (definition, references, rename, code action), Claude (`/ide`, `<leader>as`, `<leader>ab`, `<leader>aa`, `<leader>ad`), review (`<leader>gg`, `<leader>ge`, `]h` / `[h`), windows and tabs (`<leader>e`, Neovim splits, `Cmd+T`, `Cmd+1` / `Cmd+2`, `Cmd+Enter`). Keys verified against the installed versions, not from memory |

## Tests

No automated tests: this is editor config. Verification is a headless start check plus
the user's manual checks below.

## Acceptance

1. `nvim --headless "+Lazy! sync" +qa` finishes without errors, and a second plain
   headless start (`nvim --headless +qa`) prints nothing.
2. `:checkhealth lazyvim` reports no errors; `rg`, `fd` and `lazygit` resolve to real
   binaries.
3. `~/.config/nvim` is a symlink to `nvim-config`; `lazy-lock.json` exists.
4. Manual, in a Baskit TypeScript repo:
   - opening a `.ts` file attaches vtsls and ESLint diagnostics show;
   - saving reformats with Prettier in a repo that has a Prettier config, and does not
     reformat in a Biome repo;
   - Tailwind class completion works in a Tailwind repo.
5. Manual, Claude flow: `claude` + `/ide` in tab 1 connects to the Neovim in tab 2; `<leader>as` sends a selection; an edit proposal opens as a diff and
   `<leader>aa` / `<leader>ad` accept and deny it.
6. Manual, review: `<leader>gg` opens lazygit; `<leader>ge` shows a tree of only the
   changed files while `<leader>e` stays the snacks explorer; icons render (no boxes).
7. Manual, look: iTerm2 shows the "Tokyo Night Moon" profile as default after a restart;
   its background image shows through the whole Neovim tab (editor, dashboard, file
   list, popups) the same way it does in the Claude tab; `Cmd+Enter` moves the window to
   its own Space with the image, not black, and the Dock hidden.

## Out of scope

- tmux, Ghostty, WezTerm.
- The background image itself: the user picks it (currently
  `~/Documents/Pictures/anime-moon-landscape.jpg`, also set as the desktop wallpaper). It
  stays outside the public repo, since good illustrated art is
  usually copyrighted; free sources searched (Unsplash, Pixabay) had only photos or
  AI-generated illustrations.
- A full dotfiles repo (shell config, Brewfile). lazygit's config is the one exception,
  kept here because the review flow depends on it.
- Biome extra, neotest, inline AI completion: add later as their own small changes.
- Uninstalling VS Code.
- Creating the GitHub repo and running git commands (the user does this).

## Open questions

None.
