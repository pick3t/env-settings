# Neovim Keybindings & Quick Reference

> **Leader key**: `<Space>` (`maplocalleader` is `\`).
> Press `<Space>` in Normal mode and pause briefly (`~300ms`) to open the **which-key** popup menu at any time.

## Setup

Requires **Neovim 0.12+**, `git`, `rg` (ripgrep), `clangd` (for C/C++), and `tree-sitter` CLI.

```bash
# Link or copy this directory to ~/.config/nvim
ln -s ~/env-settings/nvim ~/.config/nvim
```

---

## 1. Core Editing & Clipboard

| Key | Mode | Action |
| :--- | :--- | :--- |
| `<A-j>` / `<A-k>` | Normal / Insert / Visual | Move current line or selection down / up (with auto-indent) |
| `d` / `dd` / `c` / `x` | Normal / Visual | **Delete only** without overwriting registers (`vim-cutlass`) |
| `m` / `mm` / `M` | Normal / Visual | **Cut** into register (`vim-cutlass`) |
| `gm` | Normal | Set native Vim mark (e.g. `gma` to set, `'a` to jump) |
| `gc` / `gcc` | Normal / Visual | Toggle comments (Neovim built-in) |
| `ys` / `cs` / `ds` | Normal | Add / change / delete surrounds (`nvim-surround`, e.g. `cs"'`, `ds)`, `ysiw]`) |
| `<C-n>` | Normal / Visual | Multi-cursor select next occurrence (`vim-visual-multi`) |
| `<A-c>` | Normal | Copy current **file name** to system clipboard |
| `<Space><A-c>` | Normal | Copy current **relative path** to system clipboard |
| `g*` | Normal | Highlight word under cursor without jumping (`<Esc>` clears highlight) |
| `<C-s>` | Normal / Insert / Visual | Save current file |
| `<` / `>` | Visual | Indent left / right and keep selection |

---

## 2. Navigation, Windows & Splitting

| Key | Mode | Action |
| :--- | :--- | :--- |
| `<C-h/j/k/l>` | Normal | Move focus to left / lower / upper / right window |
| `,` | Normal | Pick window by letter hint (`nvim-window`, Normal mode only) |
| `gtc` | Normal | Close current tab |
| `gf` / `<C-w>F` / `<C-w>f` / `<C-w>gf` | Normal | Open file under cursor: current window / **vertical split** / horizontal split / new tab |
| `<Space>bd` | Normal | Delete current buffer without breaking window layout (`snacks.bufdelete`) |

### Opening Files in Splits / Windows / Tabs (from Pickers & Explorers)

| Context | Vertical Split | Horizontal Split | Pick Existing Window | New Tab | Help |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **`snacks.picker`** (`<C-p>` / `<Space>fg`, etc.) | **`<C-v>`** | **`<C-s>`** | **`<S-CR>`** | **`<C-t>`** | `<Esc>` then **`?`** |
| **`snacks.explorer`** (`<Space>e` / `<Space>ntt`) | **`<C-v>`** | **`<C-s>`** | **`<S-CR>`** | **`<C-t>`** | **`?`** |
| **`oil.nvim`** (`-` directory editor) | **`<C-v>`** | **`<C-s>`** | — | **`<C-t>`** | **`g?`** |
| **Normal buffer** (cursor on file path) | **`<C-w>F`** | **`<C-w>f`** | — | **`<C-w>gf`** | — |

> Note: In `snacks.picker`, `<C-v>` / `<C-s>` / `<S-CR>` / `<C-t>` work in both Insert (input) and Normal (list) modes. If your terminal intercepts `Ctrl+v` for paste, rebind terminal paste to `Ctrl+Shift+v`.

---

## 3. Search, Picker & File Browsing (`snacks.nvim` & `oil.nvim`)

| Key | Mode | Action |
| :--- | :--- | :--- |
| `<C-p>` / `<Space>ff` | Normal | Find files (`snacks.picker`) |
| `<Space>fg` | Normal | Live grep; pass raw `rg` flags after `--` (e.g. `compute -- -t cpp` or `TODO -- -w`) |
| `<Space>fv` / `<A-f>` | Visual | Grep visual selection |
| `<Space>fw` | Normal / Visual | Grep word under cursor |
| `<Space>fb` | Normal | Switch buffers (press `dd` or `<C-d>` to delete a buffer) |
| `<Space>fr` | Normal | Recent files |
| `<Space>fh` / `<Space>th` | Normal | Help tags / search history |
| `<Space>fk` / `<Space>fc` | Normal | Search keymaps / commands |
| `<Space>fs` / `<Space>cs` | Normal | Workspace symbols / document symbols |
| `<Space>fd` | Normal | Diagnostics picker |
| `<Space>fR` | Normal | Resume last picker |
| `<Space>e` / `<Space>ntt` | Normal | Toggle file explorer / reveal current file (`snacks.explorer`) |
| `-` | Normal | Open parent directory in `oil.nvim` (edit filesystem like a buffer; `:w` applies, `q` closes) |

---

## 4. Fast Motion (`flash.nvim`)

| Key | Mode | Action |
| :--- | :--- | :--- |
| `s` | Normal / Visual / Operator | Flash jump (type 1–2 chars, press label to jump anywhere across windows) |
| `S` | Normal / Visual / Operator | Flash Treesitter (select syntax nodes by label) |
| `r` | Operator | Remote Flash (operate on distant text without moving cursor) |
| `R` | Operator / Visual | Treesitter search |
| `f` / `F` / `t` / `T` | Normal / Visual / Operator | Enhanced inline char motions with multi-line labels |

---

## 5. LSP, Completion, Formatting & Diagnostics

Supported out of the box: **C/C++** (`clangd` + `clang-format`), **Python** (`basedpyright` + `ruff`), **TypeScript/JS** (`vtsls` + `prettier`), **Rust** (`rust_analyzer` + `rustfmt`), **Shell** (`bashls` + `shfmt` + `shellcheck`), **Lua** (`lua_ls` + `stylua`).

| Key | Mode | Action |
| :--- | :--- | :--- |
| `gd` / `gD` | Normal | Go to definition / declaration |
| `gy` / `gi` / `gr` | Normal | Go to type definition / implementation / references |
| `K` / `gK` | Normal | Hover docs / signature help |
| `<Space>rn` | Normal | Rename symbol |
| `<Space>ca` / `<Space>qf` | Normal / Visual | Code action / quickfix |
| `<Space>cf` | Normal / Visual | Format buffer or selection (`conform.nvim`) |
| `<Space>uf` | Normal | Toggle format-on-save |
| `<Space>uh` | Normal | Toggle LSP inlay hints |
| `<Space>ch` | Normal (C/C++) | Switch between header (`.h`/`.hpp`) and source (`.c`/`.cpp`) |
| `<Space>cA` / `<Space>cm` | Normal (C/C++) | View `clangd` AST / memory usage |
| `[g` / `]g` (or `[d` / `]d`) | Normal | Jump to previous / next diagnostic |
| `<Space>cd` | Normal | Open line diagnostic float |
| `<Space>xx` / `<Space>xX` | Normal | Trouble diagnostics (workspace / current buffer) |
| `<Space>co` | Normal | Trouble symbols outline |
| `<Space>xL` / `<Space>xQ` | Normal | Trouble location list / quickfix list |
| `]]` / `[[` | Normal | Jump to next / previous reference of word under cursor (`snacks.words`) |
| `<Tab>` / `<S-Tab>` / `<CR>` | Insert | Navigate & accept `blink.cmp` completions (`<C-Space>` triggers manually) |
| `af` / `if` / `ac` / `ic` / `aa` / `ia` | Visual / Operator | Treesitter textobjects: outer/inner function, class, argument |

---

## 6. Git (`gitsigns.nvim`, `vim-fugitive`, `snacks.nvim`)

| Key | Mode | Action |
| :--- | :--- | :--- |
| `]h` / `[h` | Normal | Next / previous Git hunk |
| `<Space>gp` | Normal | Preview hunk diff |
| `<Space>gs` / `<Space>gr` | Normal / Visual | Stage / reset hunk |
| `<Space>gS` / `<Space>gu` | Normal | Stage buffer / undo stage hunk |
| `<Space>gb` / `<Space>gd` | Normal | Full git blame line / diff this file |
| `<Space>gG` | Normal | Open Fugitive `:Git` status (press `dt` / `dt!` on a file for tab diff) |
| `<Space>gg` / `<Space>gB` | Normal | Open LazyGit float / open line in Git browser |

---

## 7. UI, Terminal, Markdown, Folding & Custom Commands

| Key / Command | Mode | Action |
| :--- | :--- | :--- |
| `<Space>uC` | Normal | Live preview & switch colorscheme (`cyberdream` / `gruvbox-material`) |
| `<Space>un` | Normal | Show notification history |
| `<C-/>` | Normal / Terminal | Toggle floating terminal (`snacks.terminal`) |
| `<Space>mr` / `<Space>mp` | Normal (Markdown) | Toggle inline Markdown render (`render-markdown`) / browser preview |
| `za` / `zc` / `zo` / `zM` / `zR` | Normal | Toggle / close / open / close-all / open-all folds (C++ folds functions only) |
| `:Config` | Command | Open `init.lua` |
| `:Collect <cmd>` | Command | Capture Ex command output into a scratch buffer |
| `:CopyMatches [reg]` | Command | Copy all matches of the last search pattern to clipboard or register |
| `:Leet` (or `nvim leetcode.nvim`) | Command | Launch LeetCode (`leetcode.cn`, C++, `snacks-picker`) |
