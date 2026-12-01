# Changelog

## [1.0.0] - 2026-12-01

First tagged release.

### Added

- GNU Stow packages for `alacritty`, `environment.d`, `fish`, `git`, `kitty`,
  `nvim`, `starship`, and `tmux`.
- `bootstrap.sh` for fresh Fedora installs plus `check.sh` / `make check` and
  `make update` targets.
- `environment.d` so GNOME/systemd services get `EDITOR`, `TERMINAL`, `PATH`,
  `BAT_THEME`, and pager settings outside interactive shells.
- Kitty terminal config matching the existing palette, with window decorations,
  blur, opacity, powerline tabs, and font-size keybinds.
- Manifest-driven Neovim language support in `lua/config/languages.lua`:
  C/C++/CUDA, Rust, Zig, Go, Odin, D, Nim, Fortran, assembly, TypeScript/JS/React,
  Vue, Astro, HTML/CSS/SCSS, Tailwind, Python, Bash, Fish, Zsh, Perl, Julia,
  Elixir, Erlang, Java, PowerShell, OCaml, Haskell, SQL, CMake, Docker/Compose,
  Make, Kubernetes/Helm, JSON, YAML, TOML, XML, Markdown, LaTeX, and git commits.
- Mason auto-install for LSP servers, formatters, and linters; `nvim-lint` for
  linting and `mason-tool-installer` for formatter/linter binaries.
- Inline image rendering in Neovim via `snacks.image` (Kitty graphics protocol),
  Markdown rendering via `render-markdown.nvim`, LaTeX math via `tectonic`, and
  tmux passthrough support.
- Git global attributes, maintenance scheduling, commit/column/fetch defaults,
  and pager fallbacks that keep git usable without `delta`.

### Changed

- Neovim theme switching now restores the saved theme after startup and applies
  shared highlight overrides on every `ColorScheme` event.
- Starship shows `user@host` over SSH again.
- Fish uses global path entries and no longer rewrites `fish_variables`.
- Alacritty and kitty both show window decorations.

### Fixed

- Missing `gitsigns.nvim` and `tokyonight.nvim` plugins referenced by docs and
  theme switching.
- TokyoNight variant save/restore (`tokyonight-night`).
- Snacks image backdrop crash caused by a transparent `Normal` background.
- Silent formatter/linter failures when external binaries are absent.

### Notes

- First interactive Neovim launch installs any remaining language servers.
- `git-delta` and system toolchains are installed by `bootstrap.sh`; `sudo` is
  required for the Fedora packages.
- The live opencode config is intentionally not versioned because
  `~/.config/opencode/service.json` contains a generated secret.

[1.0.0]: https://github.com/WilliammGalvin/dotfiles/releases/tag/v1.0.0
