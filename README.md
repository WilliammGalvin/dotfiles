# dotfiles

Personal dotfiles for Fedora Linux, symlinked into `$HOME` with
[GNU stow](https://www.gnu.org/software/stow/).

**Release:** [v1.0.0](https://github.com/WilliammGalvin/dotfiles/releases/tag/v1.0.0)

## Install

On a fresh Fedora machine:

```sh
git clone <this-repo> ~/dotfiles
cd ~/dotfiles
./bootstrap.sh   # installs packages, then runs install.sh
```

If the packages are already installed:

```sh
./install.sh
make check
```

Each top-level directory is a stow package whose contents mirror `$HOME`:

| Package       | Deploys                       |
| ------------- | ----------------------------- |
| `alacritty`   | `~/.config/alacritty.toml`    |
| `environment` | `~/.config/environment.d/`    |
| `fish`        | `~/.config/fish/`             |
| `git`         | `~/.config/git/`              |
| `kitty`       | `~/.config/kitty/`            |
| `nvim`        | `~/.config/nvim/`             |
| `starship`    | `~/.config/starship.toml`     |
| `tmux`        | `~/.config/tmux/`             |

`install.sh` stows every package to `$HOME` with `--no-folding --restow`. The
deployed files are symlinks, so edits take effect immediately; re-run
`./install.sh` after adding or removing files. Preview a package with
`stow --simulate --no-folding --restow <pkg>`.

## Languages

Language support is defined in
[`nvim/.config/nvim/lua/config/languages.lua`](nvim/.config/nvim/lua/config/languages.lua)
and covers: C/C++/CUDA, Rust, Zig, Go, Odin, D, Nim, Fortran, assembly,
TypeScript/JS/React, Vue, Astro, HTML/CSS/SCSS, Tailwind, Python, Bash, Fish,
Zsh, Perl, Julia, Elixir, Erlang, Java, PowerShell, OCaml, Haskell, SQL, CMake,
Docker/Compose, Make, Kubernetes/Helm, JSON, YAML, TOML, XML, Markdown, LaTeX,
and git commit messages.

On first Neovim launch, Mason installs the language servers, formatters, and
linters; tree-sitter downloads the parsers. Compilers and runtimes (Rust, Zig,
Go, JDK, GHC, OCaml, Julia, Elixir, etc.) must be installed separately — see
[`nvim/.config/nvim/README.md#language-toolchains`](nvim/.config/nvim/README.md#language-toolchains).

## External tools

Prerequisites: `fish`, `starship`, `tmux`, `alacritty`, `neovim` (0.11+), `git`.

- **Mason** auto-installs language servers and the formatters/linters it supports.
- **Recommended**: `delta` (git pager; falls back to `less`)
- **Images in Neovim**: `kitty` + `ImageMagick` (`magick`)
- **Optional**: `eza`, `bat`, `fzf`, `zoxide`, `fd`, `chafa`, `make` (Telescope
  fzf extension)

Neovim details and keybinds are in
[`nvim/.config/nvim/README.md`](nvim/.config/nvim/README.md).
