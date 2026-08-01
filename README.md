# Neovim config (LazyVim)

My personal Neovim setup, built on [LazyVim](https://www.lazyvim.org/).

## Install on a new machine

```bash
# Back up any existing config first
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null || true
mv ~/.local/share/nvim ~/.local/share/nvim.bak 2>/dev/null || true

git clone https://github.com/jameszcheng/nvim ~/.config/nvim
nvim   # first launch installs all plugins automatically
```

`lazy-lock.json` pins exact plugin versions, so a fresh clone reproduces this
setup. To update plugins later: `:Lazy sync` (then commit the changed lock).

## Requirements

- Neovim >= 0.9 (built on 0.11)
- `git`, a C compiler (`gcc`/`cc`), `make`, `node` (npm)
- `ripgrep` (`rg`) for search
- A **`tree-sitter` CLI** — nvim-treesitter's `main` branch needs it to build
  parsers. On a modern machine mason auto-installs it on first launch (nothing
  to do). On **glibc <= 2.35** boxes (Ubuntu 22.04 / WSL) the auto-installed
  binary fails — see the gotcha below.
- A Nerd Font in your terminal for icons
- Optional: `fzf`, `fd`, `lazygit` (lazygit powers `<leader>gg`)

**On a typical modern machine, just clone + launch — everything (including
treesitter parsers) installs automatically.** The gotcha below only applies to
old-glibc Linux.

## What's customized

- LSP servers auto-installed: bashls, pyright, ts_ls, lua_ls (`lua/plugins/lsp.lua`)
- Extra treesitter parsers (`lua/plugins/treesitter.lua`)
- vim-fugitive + telescope, plus find keymaps (`lua/plugins/editor.lua`, `lua/config/keymaps.lua`)
- neo-tree tweaks: hide dotfiles, width 30, follow current file (`lua/plugins/filetree.lua`)
- Options incl. hover/signature float border styling (`lua/config/options.lua`)

## Gotcha: treesitter + old glibc (e.g. Ubuntu 22.04 / WSL)

nvim-treesitter's `main` branch shells out to a `tree-sitter` CLI. The official
v0.26+ binaries and the npm/nvm one require **GLIBC 2.39**. On glibc 2.35 boxes
parser builds fail with `version 'GLIBC_2.39' not found`. Fix — install the
newest release still built on glibc <= 2.35 (v0.25.10) ahead of nvm on `PATH`:

```bash
curl -sL https://github.com/tree-sitter/tree-sitter/releases/download/v0.25.10/tree-sitter-linux-x64.gz \
  | gunzip > ~/.local/bin/tree-sitter && chmod +x ~/.local/bin/tree-sitter
# ensure ~/.local/bin precedes your nvm bin in PATH, then in nvim: :TSUpdate
```
