#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"

# Fedora packages used by these dotfiles. --skip-unavailable keeps this usable
# across releases where a package is renamed or moved.
fedora_packages="
stow git fish tmux alacritty kitty neovim bat git-delta eza fzf zoxide
lazygit btop direnv chafa ImageMagick fd-find ripgrep make gcc clang
clang-tools-extra python3 golang nodejs22 nodejs22-npm java-latest-openjdk-devel
cmake perl ShellCheck shfmt jq curl unzip gh fontconfig zig zsh
"

if command -v dnf >/dev/null 2>&1; then
	printf 'Installing Fedora packages...\n'
	# shellcheck disable=SC2086
	sudo dnf install -y --skip-unavailable $fedora_packages
else
	printf 'warning: dnf not found; install these manually:\n%s\n' "$fedora_packages"
fi

if ! command -v cargo >/dev/null 2>&1; then
	printf 'Installing Rust (rustup)...\n'
	curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
	# shellcheck disable=SC1091
	. "$HOME/.cargo/env"
fi

if ! command -v starship >/dev/null 2>&1; then
	printf 'Installing starship...\n'
	mkdir -p "$HOME/.local/bin"
	curl -sS https://starship.rs/install.sh | sh -s -- -y -b "$HOME/.local/bin"
fi

./install.sh

git maintenance start >/dev/null 2>&1 || true

printf '\nBootstrap complete.\n'
printf 'Log out and back in once for environment.d, then run: make check\n'
