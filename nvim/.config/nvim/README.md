# William's NeoVim config 🧸

This repository is my current nvim config for personal development.<br>
<sub><i>(I use neovim btw)</i></sub>

## Keybinds

`<leader>` = `" "` (space)  
`<localleader>` = `"\\"`

### Editor

**Normal mode**

> *general*

- `Esc` clear search highlight

> *window navigation and splits*

- `Ctrl + h` go to left window
- `Ctrl + l` go to right window
- `Ctrl + j` go to lower window
- `Ctrl + k` go to upper window
- `Leader + |` split window vertically
- `Leader + -` split window horizontally

> *scrolling and searching*

- `Ctrl + d` half-page down, keep cursor centered
- `Ctrl + u` half-page up, keep cursor centered
- `n` next search match, centered
- `N` previous search match, centered

> *editing*

- `J` join lines, keep cursor position
- `x` delete character without yanking
- `Leader + d` delete without yanking
- `Leader + s + r` replace word under cursor in file

**Visual mode**

> *indenting*

- `<` indent left, keep selection
- `>` indent right, keep selection

> *moving lines*

- `J` move selected lines down
- `K` move selected lines up

> *editing*

- `Leader + d` delete selection without yanking
- `Leader + p` paste over selection, keep register

### Terminal

**Normal mode**

- `Leader + f + t` toggle terminal at the bottom

**Terminal mode**

- `Leader + f + t` toggle terminal
- `Esc Esc` close terminal

### Buffers

**Normal mode**

- `Shift + l` next buffer
- `Shift + h` previous buffer
- `Leader + b + d` delete buffer
- `Leader + b + o` delete other buffers
- `Leader + b + b` delete all buffers

### Explorer

**Normal mode**

- `Leader + e` toggle file explorer

**Inside the explorer**

- `/` fuzzy search files
- `f` filter files
- `Ctrl + x` clear filter
- `a` add file or folder (end the name with `/`)
- `d` `r` `c` `m` delete, rename, copy, move
- `H` toggle hidden files
- `?` show all keymaps
- `q` close

### Find

**Normal mode**

- `Leader + f + f` find files
- `Leader + f + g` live grep
- `Leader + f + w` grep word under cursor
- `Leader + f + b` find buffers
- `Leader + f + r` recent files
- `Leader + f + h` help pages
- `Leader + f + k` search keymaps
- `Leader + f + T` find TODO comments
- `Leader + /` search in current file

### Code

**Normal mode**

- `g + d` go to definition
- `g + D` go to declaration
- `K` hover docs
- `Leader + r + n` rename symbol
- `Leader + c + a` code action
- `Leader + c + d` line diagnostics
- `Leader + c + x` jump to context (function header)
- `Leader + c + f` format buffer or selection
- `] + d` / `[ + d` next / previous diagnostic
- `] + t` / `[ + t` next / previous TODO comment

### Git

**Normal mode**

- `] + h` / `[ + h` next / previous hunk
- `Leader + g + s` stage hunk
- `Leader + g + r` reset hunk
- `Leader + g + p` preview hunk
- `Leader + g + b` blame line
- `Leader + g + B` toggle inline blame
- `Leader + g + d` diff against index

**Visual mode**

- `Leader + g + s` stage selected lines
- `Leader + g + r` reset selected lines

### Colorscheme

**Normal mode**

- `Leader + u + c` pick a colorscheme (with preview)
- `Leader + u + n` next colorscheme
- `Leader + u + p` previous colorscheme

### Misc

**Normal mode**

- `Leader + n + h` message history
- `Leader + ?` keymaps for the current buffer

**Commands**

- `:Theme [name]` set a colorscheme; `:Theme!` picks from all installed ones
- `:FormatToggle` toggle format-on-save; `:FormatToggle!` toggles the current buffer

## Rust

Rust support comes from `rustaceanvim`; `cargo`, `rustc`, and `rust-analyzer`
must be on your `PATH`. `rustfmt` handles formatting, and `crates.nvim`
autocompletes crate names in `Cargo.toml`.

**Normal mode**

- `Leader + c + a` code action (rust-analyzer)
- `K` hover actions
- `Leader + r + r` runnables
- `Leader + r + d` debuggables
- `Leader + r + t` testables
- `Leader + r + e` expand macro
- `Leader + r + p` parent module

## Zig

Install Zig and make sure `zig` is on your `PATH`. On the next Neovim startup,
Mason installs ZLS and Neovim enables it for Zig files. If needed, install it
manually with `:MasonInstall zls`. Check the connection with `:LspInfo`.

## TypeScript and React

On the next Neovim startup, Mason installs the TypeScript language server and
ESLint language server. Neovim enables both for JavaScript, TypeScript, and
React files. Tree-sitter installs JavaScript, TypeScript, TSX, HTML, and CSS
parsers. Prettier formats JavaScript/TypeScript, JSX/TSX, JSON, CSS, HTML, and
Markdown on save when it is available in the project.

For full project-aware TypeScript diagnostics and formatting, install the
project's own development dependencies from its root:

```sh
npm install --save-dev typescript prettier
```

React projects should also include `react`, `react-dom`, `@types/react`, and
`@types/react-dom` as appropriate for their setup. ESLint diagnostics use the
project's ESLint installation and configuration. Tailwind CSS class suggestions
are provided by the Tailwind language server in supported files such as JSX
and TSX; open a project with a Tailwind CSS config or stylesheet for project-aware
completion.

## Language support

Language support is defined in `lua/config/languages.lua`. On first launch
Mason installs the language servers, formatters, and linters; tree-sitter
installs the parsers. `conform.nvim` formats on save, `nvim-lint` lints on
enter/write, and both skip missing binaries gracefully.

Configured: C/C++/CUDA, Rust, Zig, Go, Odin, D, Nim, Fortran, assembly,
TypeScript/JS/React, Vue, Astro, HTML/CSS/SCSS, Tailwind, Python, Bash, Fish,
Zsh, Perl, Julia, Elixir, Erlang, Java, PowerShell, OCaml, Haskell, SQL, CMake,
Docker/Compose, Make, Kubernetes/Helm, JSON, YAML, TOML, XML, Markdown, LaTeX,
and git commit messages.

### Language toolchains

Mason provides the servers and most formatters/linters, but these must be on
your `PATH`:

- Rust: `rustup` (`rust-analyzer`, `rustfmt`, `clippy`)
- Zig: `zig`
- Go: `go`
- Odin: `odin`, `odinfmt`
- D: `dmd` or `ldc`, `dfmt`
- Nim: `nim` (`nimpretty`)
- Perl: `perl`, `perltidy`, `perlcritic`
- Julia: `julia`, `JuliaFormatter.jl`
- Elixir/Erlang: `elixir`, `erlang`, `erlfmt`
- Java: JDK 21+
- PowerShell: `pwsh`
- OCaml: `opam` / `dune`, plus `ocamlformat`
- Haskell: `ghc` plus `cabal` or `stack`, plus `fourmolu`
- CMake: `cmake`
- Kubernetes/Helm: `helm`
- LaTeX: a TeX distribution
- Python: `python3`; web projects: `node` / `npm`

## Images and Markdown

`snacks.nvim` renders images inline in Markdown, HTML, TSX/JS, CSS, Vue, Svelte,
SCSS, LaTeX, and Typst using the Kitty Graphics Protocol. `render-markdown.nvim`
handles in-buffer Markdown styling, and LaTeX math is rendered too.

Requirements: a Kitty-graphics terminal (`ghostty`, `kitty`, or `foot`) and
`ImageMagick` (`magick`), plus `allow-passthrough on` inside tmux (Omarchy's
tmux config already sets this). If images do not appear, run
`:checkhealth snacks`. Optional: `tectonic` or `pdflatex` for LaTeX math, and
`mmdc` for Mermaid diagrams. `chafa.nvim` remains available via `:ViewImage` as
a fallback for terminals without Kitty graphics support.

## Plugins

**Core**

- [lazy.nvim](https://github.com/folke/lazy.nvim) plugin manager
- [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) shared Lua utilities

**Navigation**

- [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim) file explorer sidebar
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) fuzzy finder
- [telescope-fzf-native.nvim](https://github.com/nvim-telescope/telescope-fzf-native.nvim) faster fuzzy matching

**Syntax**

- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) syntax parsing and highlighting
- [nvim-treesitter-context](https://github.com/nvim-treesitter/nvim-treesitter-context) pins the current function header
- [rainbow-delimiters.nvim](https://github.com/HiPhish/rainbow-delimiters.nvim) bracket colors by depth

**LSP and coding**

- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) server definitions
- [mason.nvim](https://github.com/mason-org/mason.nvim) and [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim) server installer
- [blink.cmp](https://github.com/saghen/blink.cmp) autocompletion
- [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) snippet collection
- [nvim-autopairs](https://github.com/windwp/nvim-autopairs) auto-close brackets and quotes
- [fidget.nvim](https://github.com/j-hui/fidget.nvim) LSP progress indicator
- [conform.nvim](https://github.com/stevearc/conform.nvim) format on save
- [nvim-lint](https://github.com/mfussenegger/nvim-lint) linting
- [mason-tool-installer.nvim](https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim) install formatters/linters
- [rustaceanvim](https://github.com/mrcjkb/rustaceanvim) Rust tooling
- [crates.nvim](https://github.com/saecki/crates.nvim) crate name completion

**Git**

- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) signs, hunks and blame

**UI**

- [aether.nvim](https://github.com/omacom/aether.nvim) Omarchy theme (`omarchy theme set`), default when available
- [oxocarbon.nvim](https://github.com/nyoom-engineering/oxocarbon.nvim) default colorscheme off-Omarchy
- [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) alternate colorscheme
- [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) statusline
- [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) buffer tabs
- [noice.nvim](https://github.com/folke/noice.nvim) command line and message popups
- [which-key.nvim](https://github.com/folke/which-key.nvim) key hints
- [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim) indent guides
- [vim-illuminate](https://github.com/RRethy/vim-illuminate) highlights the word under the cursor
- [todo-comments.nvim](https://github.com/folke/todo-comments.nvim) highlights and searches TODOs
- [mini.hipatterns](https://github.com/echasnovski/mini.hipatterns) hex color previews
- [mini.icons](https://github.com/nvim-mini/mini.icons) file icons
- [snacks.nvim](https://github.com/folke/snacks.nvim) start dashboard and inline images
- [satellite.nvim](https://github.com/lewis6991/satellite.nvim) scrollbar for diagnostics and git signs
- [obsidian.nvim](https://github.com/obsidian-nvim/obsidian.nvim) notes vault integration
- [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) in-buffer Markdown rendering
- [cord.nvim](https://github.com/vyfor/cord.nvim) Discord rich presence
- [chafa.nvim](https://github.com/princejoogie/chafa.nvim) image previews
