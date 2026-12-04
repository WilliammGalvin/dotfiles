# dotfiles

Personal dotfiles for Omarchy (Arch) and Fedora, symlinked into `$HOME` with
[GNU stow](https://www.gnu.org/software/stow/).

Designed to **defer to Omarchy**: terminals, tmux, starship, hypr, and theming
stay under `omarchy theme set` / `omarchy refresh`. This repo only manages
shell, git, editor, and environment.

**Release:** [v1.0.0](https://github.com/WilliammGalvin/dotfiles/releases/tag/v1.0.0)

## Install

On Omarchy:

```sh
git clone <this-repo> ~/dotfiles
cd ~/dotfiles
./bootstrap.sh   # omarchy pkg add + ./install.sh
```

On Fedora:

```sh
git clone <this-repo> ~/dotfiles
cd ~/dotfiles
./bootstrap.sh   # dnf install + ./install.sh
```

If the packages are already installed:

```sh
./install.sh
make check
```

## Syncing another machine

The repo is the source of truth; every machine stows the same four packages.
Machine-local state is never committed: gh tokens, fish's generated
`fish_variables`, `~/vault`, and the project directories pinned on the
dashboard (missing ones are hidden).

First time on a second Omarchy machine:

```sh
git clone https://github.com/williammgalvin/dotfiles ~/dotfiles
cd ~/dotfiles
./bootstrap.sh                  # packages + ./install.sh
gh auth login                   # git's credential helper calls `gh`
chsh -s "$(command -v fish)"    # optional: make fish the login shell
```

On either machine, after the other one pushes:

```sh
cd ~/dotfiles
make sync        # git pull --ff-only + ./install.sh
make check
```

`make sync` re-stows the packages, so added, moved, and deleted files are
reflected. It never overwrites real files; conflicts are backed up to
`~/.local/share/dotfiles/backups/`. Restart Neovim afterwards; `:source` does
not reload plugin specs. Plugins stay pinned by `lazy-lock.json`; `make update`
refreshes them and the Mason tools.

Each top-level directory is a stow package whose contents mirror `$HOME`:

| Package       | Deploys                    | Notes                              |
| ------------- | -------------------------- | ---------------------------------- |
| `environment` | `~/.config/environment.d/` | Coexists with Omarchy's fcitx conf |
| `fish`        | `~/.config/fish/`          | Extra shell; Omarchy default stays bash |
| `git`         | `~/.config/git/` + `~/.local/bin/` | Merges Omarchy defaults + delta fallbacks |
| `nvim`        | `~/.config/nvim/`          | Custom config; uses `aether` on Omarchy |

`install.sh` stows only these four packages with `--no-folding --restow`.
Existing real files are backed up to `~/.local/share/dotfiles/backups/` first,
never overwritten. The deployed files are symlinks, so edits take effect
immediately; re-run `./install.sh` after adding or removing files. Override
with `DOTFILES_PACKAGES="fish nvim" ./install.sh`. Preview with
`stow --simulate --no-folding --restow <pkg>`.

## Omarchy-owned (not in this repo)

These are managed by Omarchy and intentionally absent here:

- Terminals: `alacritty` (`general.import` → theme), `kitty` (`include` → theme),
  `foot`, `ghostty` — change with `omarchy theme set <name>`, reset with
  `omarchy refresh config <path>`.
- `tmux` (`~/.config/tmux/tmux.conf`) — Omarchy's `C-Space` + theme-aware config.
  Reset with `omarchy refresh tmux`.
- `starship` (`~/.config/starship.toml`) — Omarchy's minimal cyan prompt.
- `hypr` (`~/.config/hypr/`) — edit `bindings.lua` / `monitors.lua` directly,
  validate with `hyprctl reload` + `hyprctl configerrors`.
- `omarchy` (`~/.config/omarchy/`) — shell, themes, hooks.

To customize themed apps for every theme, write a template in
`~/.config/omarchy/themed/` (see `omarchy theme set --help` and the Omarchy
theming guide), not a stow package.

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

On Omarchy, Neovim defaults to the `aether` colorscheme generated from the
current theme (`omarchy theme set`), with `oxocarbon`/`tokyonight` as fallbacks.

## External tools

Prerequisites: `fish`, `neovim` (0.11+), `git`, `stow`, and `gh` (GitHub
credentials; run `gh auth login` once per machine).

- **Mason** auto-installs language servers and the formatters/linters it supports.
- **Recommended**: `delta` (git pager; falls back to `less`)
- **Images in Neovim**: a Kitty-graphics terminal + `ImageMagick` (`magick`)
- **Optional**: `eza`, `bat`, `fzf`, `zoxide`, `fd`, `chafa`, `make` (Telescope
  fzf extension)

Neovim details and keybinds are in
[`nvim/.config/nvim/README.md`](nvim/.config/nvim/README.md).
