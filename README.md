# nvim-config

My Neovim config, built on [LazyVim](https://www.lazyvim.org/), plus the
iTerm2 profile that goes with it. It is set up for coding in one iTerm2 window with two
tabs: [Claude Code](https://docs.claude.com/en/docs/claude-code)
in one, Neovim in the other, linked through
[claudecode.nvim](https://github.com/coder/claudecode.nvim).

What's on top of the LazyVim defaults:

- Extras: `ai.claudecode`, `lang.typescript`, `linting.eslint`, `formatting.prettier`,
  `lang.tailwind`, `lang.json`, `lang.docker`, `lang.markdown`, `ui.smear-cursor`
  (see `lazyvim.json`)
- Prettier only formats in projects that have a Prettier config
  (`lua/config/options.lua`), and vtsls never formats (`lua/plugins/vtsls.lua`), so
  Biome projects are left alone
- The Tailwind language server only starts in projects that use Tailwind
  (`lua/plugins/tailwind.lua`)
- claudecode.nvim with `provider = "none"`: Claude runs in its own terminal tab, not
  inside Neovim (`lua/plugins/claudecode.lua`)
- neo-tree only for `<Space>ge`, a tree of just the changed files; `<Space>e` stays the
  snacks explorer (`lua/plugins/neo-tree.lua`)
- tokyonight with a transparent background, so the terminal background shows through,
  no italic keywords, stronger diff colors and a dim scope line
  (`lua/plugins/colorscheme.lua`)
- Absolute line numbers (`lua/config/options.lua`) and inlay hints off by default,
  `<Space>uh` toggles them (`lua/plugins/inlay-hints.lua`)
- `<Space>gv` toggles review highlights in the open file: changed lines and changed
  words colored (`lua/plugins/gitsigns.lua`)
- lazygit draws on a solid background, so windows behind it don't show through
  (`lua/plugins/lazygit.lua`), and renders diffs with delta (`lazygit/config.yml`)
- `:Tutor` re-enabled (`lua/config/lazy.lua`)

Daily keys are in [CHEATSHEET.md](CHEATSHEET.md). Design decisions are in
[docs/plans/spec-neovim-setup.md](docs/plans/spec-neovim-setup.md).

## Install

### 1. Tools

```sh
brew install neovim
brew install --cask font-jetbrains-mono-nerd-font
```

ripgrep, fd, lazygit and delta come from their GitHub release binaries into `~/.local/bin`
(must be on `PATH`). On macOS 14, Homebrew has no bottles, so `brew install ripgrep fd`
compiles Rust and LLVM from source, which takes hours on an 8 GB machine.

```sh
cd "$(mktemp -d)"

curl -fsSLO https://github.com/BurntSushi/ripgrep/releases/download/16.0.0/ripgrep-16.0.0-aarch64-apple-darwin.tar.gz
curl -fsSLO https://github.com/sharkdp/fd/releases/download/v10.5.2/fd-v10.5.2-aarch64-apple-darwin.tar.gz
curl -fsSLO https://github.com/jesseduffield/lazygit/releases/download/v0.66.3/lazygit_0.66.3_darwin_arm64.tar.gz
curl -fsSLO https://github.com/dandavison/delta/releases/download/0.23.0/delta-0.23.0-aarch64-apple-darwin.tar.gz

tar -xzf ripgrep-16.0.0-aarch64-apple-darwin.tar.gz
tar -xzf fd-v10.5.2-aarch64-apple-darwin.tar.gz
tar -xzf lazygit_0.66.3_darwin_arm64.tar.gz lazygit
tar -xzf delta-0.23.0-aarch64-apple-darwin.tar.gz

mkdir -p ~/.local/bin
cp ripgrep-16.0.0-aarch64-apple-darwin/rg fd-v10.5.2-aarch64-apple-darwin/fd lazygit \
  delta-0.23.0-aarch64-apple-darwin/delta ~/.local/bin/
```

To update one of them, repeat its lines with the newer version from the release page.

Needs Neovim 0.11.2 or newer, plus git, Node.js (language servers run on Node), and the
Xcode Command Line Tools (Treesitter compiles parsers).

### 2. Link the configs

```sh
ln -s ~/Documents/Development/Personal/nvim-config ~/.config/nvim
ln -s ~/Documents/Development/Personal/nvim-config/iterm2/tokyonight-moon.json \
  ~/Library/Application\ Support/iTerm2/DynamicProfiles/tokyonight-moon.json
mkdir -p ~/Library/Application\ Support/lazygit
ln -s ~/Documents/Development/Personal/nvim-config/lazygit/config.yml \
  ~/Library/Application\ Support/lazygit/config.yml
```

### 3. iTerm2

`iterm2/tokyonight-moon.json` is an iTerm2 Dynamic Profile named "Tokyo Night Moon": the
same palette as Neovim, the Nerd Font, a background illustration drawn inside the window,
and left Option as Esc+ (Alt). Neovim's background is transparent, so both tabs show the
same image.

The image path in `"Background Image Location"` points to a file outside this repo
(illustrations are usually copyrighted, and the repo is public). On another machine,
put your own image somewhere and change that path.

Make it the default profile, set the margins (a global iTerm2 setting, not part of the
profile), and use macOS's native full screen, then restart iTerm2:

```sh
defaults write com.googlecode.iterm2 "Default Bookmark Guid" -string "B7D4C689-F00A-4E56-92DD-493BA13ECC8E"
defaults write com.googlecode.iterm2 TerminalMargin -int 136
defaults write com.googlecode.iterm2 TerminalVMargin -int 38
defaults write com.googlecode.iterm2 ExtendBackgroundColorIntoMargins -bool false
defaults write com.googlecode.iterm2 UseLionStyleFullscreen -bool true
defaults write com.googlecode.iterm2 ShowFullScreenTabBar -bool false
```

`Cmd+Enter` (or the green button) moves iTerm2 to its own Space, where the Dock and menu
bar hide by themselves. Out of full screen it is a normal window.

- Change the look: edit the JSON; new windows pick it up.
- Image more or less visible: `"Blend"` (1 hides the image, 0 shows it at full strength).
- The profile points at a prepared copy of the image with a dark panel baked in behind
  the text. The panel is sized for full screen on a 1440×900 screen with these margins;
  on another screen size or with other margins it won't line up and the copy has to be
  regenerated.

### 4. First start

```sh
nvim
```

lazy.nvim installs the plugins, then Mason installs the language servers and
formatters. Wait until `:Mason` shows nothing still installing, then restart Neovim.

Treesitter needs the `tree-sitter` CLI on `PATH`. Mason installs it, but only adds it
to `PATH` once Mason has loaded, so link it:

```sh
ln -s ~/.local/share/nvim/mason/bin/tree-sitter ~/.local/bin/tree-sitter
```

Run `:checkhealth lazyvim` if something looks off. A warning about `fzf` is expected:
the picker is snacks, which doesn't need it.

## Daily use

1. Open iTerm2 and `cd` into the project.
2. Tab 1: `claude`. `Cmd+T` for tab 2: `nvim`, then `<Space>e` for the file list.
3. Back in tab 1 (`Cmd+1`), type `/ide` and pick Neovim.
4. Claude's edit proposals open as a diff in the Neovim tab (`Cmd+2`): `<Space>aa`
   accepts, `<Space>ad` rejects.
5. Before committing, review with `<Space>ge` (changed files) or `<Space>gg` (lazygit).

Run `nvim` before `/ide`: Claude can only connect to a Neovim that is already running
in the same project folder.

## Updating and rolling back

`lazy-lock.json` pins every plugin version and is committed.

- Update: `:Lazy update`, check that everything still works, then commit
  `lazy-lock.json`.
- Something broke after an update:

  ```sh
  git checkout lazy-lock.json
  ```

  then run `:Lazy restore` in Neovim to go back to the pinned versions.
