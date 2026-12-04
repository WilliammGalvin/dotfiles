#!/usr/bin/env sh
# Bootstrap the tools these dotfiles need, then run ./install.sh.
#
# - On Omarchy/Arch: uses `omarchy pkg add` (falls back to pacman), and never
#   touches Omarchy-managed configs. Terminals, themes, tmux, and starship
#   stay under `omarchy theme set` / `omarchy refresh`.
# - On Fedora: uses dnf with the original package list (minus terminals, which
#   are optional there too).
set -eu
cd "$(dirname "$0")"

OS_ID="$(sed -n 's/^ID=//p' /etc/os-release 2>/dev/null | tr -d '"' || true)"
LIKE="$(sed -n 's/^ID_LIKE=//p' /etc/os-release 2>/dev/null | tr -d '"' || true)"

is_omarchy() {
	case "$OS_ID $LIKE" in
		*omarchy*|*arch*) return 0 ;;
		*) return 1 ;;
	esac
}

have() { command -v "$1" >/dev/null 2>&1; }

if is_omarchy; then
	printf 'Detected Omarchy/Arch (%s). Installing with omarchy pkg...\n' "$OS_ID"

	# CLI tools only — no terminals, no hypr, no theming. Those stay with Omarchy.
	arch_packages="stow git fish tmux neovim starship bat eza fzf zoxide fd ripgrep lazygit btop direnv chafa imagemagick github-cli jq curl unzip make gcc clang python go nodejs npm cmake perl shellcheck shfmt zsh"

	if have omarchy; then
		# shellcheck disable=SC2086
		omarchy pkg add $arch_packages || printf 'warning: some packages failed; continuing\n'
	elif have pacman; then
		# shellcheck disable=SC2086
		sudo pacman -S --needed --noconfirm $arch_packages || printf 'warning: some packages failed; continuing\n'
	else
		printf 'warning: no omarchy/pacman found; install these manually:\n%s\n' "$arch_packages"
	fi

	printf '\nOmarchy owns terminals/tmux/starship/hypr. To change them:\n'
	printf '  omarchy theme set <name>      # colors for all terminals + apps\n'
	printf '  omarchy refresh tmux          # reset tmux to Omarchy defaults\n'
	printf '  omarchy install terminal ghostty|kitty|alacritty|foot\n'
	printf '\nThis repo only stows: environment, fish, git, nvim.\n'
else
	# Fedora packages used by these dotfiles. --skip-unavailable keeps this usable
	# across releases where a package is renamed or moved.
	# NOTE: terminals (alacritty/kitty) are intentionally not required — install
	# your preferred one separately.
	fedora_packages="stow git fish tmux neovim bat git-delta eza fzf zoxide lazygit btop direnv chafa ImageMagick fd-find ripgrep make gcc clang clang-tools-extra python3 golang nodejs22 nodejs22-npm java-latest-openjdk-devel cmake perl ShellCheck shfmt jq curl unzip gh fontconfig zig zsh starship"

	if have dnf; then
		printf 'Installing Fedora packages...\n'
		# shellcheck disable=SC2086
		sudo dnf install -y --skip-unavailable $fedora_packages
	else
		printf 'warning: dnf not found; install these manually:\n%s\n' "$fedora_packages"
	fi
fi

if ! have cargo; then
	printf 'Installing Rust (rustup)...\n'
	curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
	# shellcheck disable=SC1091
	. "$HOME/.cargo/bin/env" 2>/dev/null || . "$HOME/.cargo/env" 2>/dev/null || true
fi

if ! have starship; then
	printf 'Installing starship...\n'
	mkdir -p "$HOME/.local/bin"
	curl -sS https://starship.rs/install.sh | sh -s -- -y -b "$HOME/.local/bin"
fi

./install.sh

git maintenance start >/dev/null 2>&1 || true

if have gh && ! gh auth status >/dev/null 2>&1; then
	printf '\nAuthenticate GitHub once per machine (`gh` is the git credential helper):\n'
	printf '  gh auth login\n'
fi

if have fish; then
	login_shell="$(getent passwd "$(id -un)" 2>/dev/null | cut -d: -f7 || true)"
	fish_shell="$(command -v fish)"
	if [ "$login_shell" != "$fish_shell" ]; then
		printf '\nOptional: make fish the login shell with `chsh -s %s`.\n' "$fish_shell"
	fi
fi

printf '\nBootstrap complete.\n'
if is_omarchy; then
	printf 'Reload fish with `exec fish`, then run: make check\n'
else
	printf 'Log out and back in once for environment.d, then run: make check\n'
fi
