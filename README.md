# dotfiles

My configuration for [Neovim](https://neovim.io) and the file manager [Yazi](https://yazi-rs.github.io), used on Arch Linux with [Omarchy](https://omarchy.org).

The Neovim setup is small on purpose. It uses the plugin manager, LSP client and completion that are built into Neovim 0.12, and adds plugins only where they help.

## What's inside

| Path | Content |
| :--- | :--- |
| `.config/nvim/init.lua` | Entry point, sets the leader key and loads the files below |
| `.config/nvim/lua/config/options.lua` | Editor options |
| `.config/nvim/lua/config/keymaps.lua` | General keymaps |
| `.config/nvim/lua/config/plugins.lua` | Plugins, their setup and their keymaps |
| `.config/nvim/lua/config/lsp.lua` | Language servers for Lua and Rust, completion, diagnostics |
| `.config/nvim/nvim-pack-lock.json` | Exact plugin versions |
| `.config/yazi/yazi.toml` | Yazi, set to always show hidden files |

## Requirements

- Neovim 0.12 or later and Git
- [fzf](https://github.com/junegunn/fzf) and [ripgrep](https://github.com/BurntSushi/ripgrep) for searching
- [Yazi](https://github.com/sxyazi/yazi) and [lazygit](https://github.com/jesseduffield/lazygit), which open inside Neovim
- `lua-language-server`, `rust-analyzer` and clippy for language support
- `tree-sitter` CLI and a C compiler for Rust syntax highlighting
- A [Nerd Font](https://www.nerdfonts.com) for the icons

## Setup

Move your own `~/.config/nvim` and `~/.config/yazi` out of the way first, if you have them. Then clone the repository and link the two folders:

```sh
git clone https://github.com/HabelJonas/dotfiles.git ~/Projects/dotfiles
ln -s ~/Projects/dotfiles/.config/nvim ~/.config/nvim
ln -s ~/Projects/dotfiles/.config/yazi ~/.config/yazi
```

Start `nvim` and confirm the plugin installation. For Rust, run `:TSInstall rust` once, otherwise opening a Rust file shows an error.

To update the plugins later, run `:lua vim.pack.update()`.

## Keymaps

The leader key is <kbd>Space</kbd>. Press it and wait a moment, and [which-key](https://github.com/folke/which-key.nvim) shows what is available.

### Files and search

| Keys | Action |
| :--- | :--- |
| `Space Space` | Find files |
| `Space f f` | Search in all files |
| `Space f h` | Search the help |
| `Space e` | Open Yazi |
| `Space w` | Save |
| `Space q` | Quit |

### Buffers and windows

| Keys | Action |
| :--- | :--- |
| `Space b b` | List buffers |
| `Shift h`, `Shift l` | Previous, next buffer |
| `Space b c` | Close a split window |
| `Ctrl h`, `Ctrl j`, `Ctrl k`, `Ctrl l` | Move between windows |

### Git

| Keys | Action |
| :--- | :--- |
| `Space g g` | Open lazygit |
| `Space g l`, `Space g f` | Log of the repository, of the current file |
| `Space g d`, `Space g q` | Open, close the diff view |
| `Space g h` | History of the current file as diffs |
| `[ h`, `] h` | Previous, next changed hunk |
| `Space g p` | Preview a hunk |
| `Space g s`, `Space g r` | Stage or unstage, reset a hunk |
| `Space g b` | Blame the current line |

### Code

| Keys | Action |
| :--- | :--- |
| `g d` | Go to definition |
| `Space c f` | Format the file |
| `J`, `K` in visual mode | Move the selected lines down, up |
| `Esc` | Clear the search highlight |

Neovim's own LSP keymaps work too: `grn` to rename, `gra` for code actions, `grr` for references and `K` for documentation.

## Plugins

- **Search and files:** [fzf-lua](https://github.com/ibhagwan/fzf-lua), [yazi.nvim](https://github.com/mikavilpas/yazi.nvim)
- **Git:** [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim), [diffview.nvim](https://github.com/sindrets/diffview.nvim), [snacks.nvim](https://github.com/folke/snacks.nvim) for lazygit
- **Code:** [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig), [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter), [nvim-autopairs](https://github.com/windwp/nvim-autopairs)
- **Look and feel:** [tokyonight.nvim](https://github.com/folke/tokyonight.nvim), [which-key.nvim](https://github.com/folke/which-key.nvim), [smear-cursor.nvim](https://github.com/sphamba/smear-cursor.nvim), [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons)
- **Library:** [plenary.nvim](https://github.com/nvim-lua/plenary.nvim), used by other plugins
