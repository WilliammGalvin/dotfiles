#!/usr/bin/env sh
# Stow the dotfiles packages that are safe to manage alongside Omarchy.
#
# Omarchy owns these configs (themes, keybinds, terminal colors) — this repo
# deliberately does NOT stow them:
#   alacritty, kitty, foot, ghostty, starship, tmux, hypr, omarchy,
#   btop, lazygit
# Manage those with `omarchy theme set`, `omarchy refresh <app>`, and files
# under ~/.config/omarchy/ instead. See README.md.
#
# Safe packages stowed here:
#   environment, fish, git, nvim
#
# Existing real files are backed up (never overwritten) before stowing.
set -eu
cd "$(dirname "$0")"

if ! command -v stow >/dev/null 2>&1; then
	printf 'error: GNU stow is not installed\n' >&2
	printf 'hint: on Omarchy run `omarchy pkg add stow`, on Fedora `sudo dnf install stow`\n' >&2
	exit 1
fi

# Allow overriding: DOTFILES_PACKAGES="fish nvim" ./install.sh
PACKAGES="${DOTFILES_PACKAGES:-environment fish git nvim}"

# Files Omarchy manages that we must never clobber. If stow would touch one,
# abort that package with a hint instead of overwriting Omarchy state.
OMARCHY_MANAGED="\
$HOME/.config/alacritty/alacritty.toml \
$HOME/.config/kitty/kitty.conf \
$HOME/.config/foot/foot.ini \
$HOME/.config/ghostty/config \
$HOME/.config/starship.toml \
$HOME/.config/tmux/tmux.conf \
$HOME/.config/hypr \
$HOME/.config/omarchy \
$HOME/.config/btop \
$HOME/.config/lazygit \
"

BACKUP_DIR="${DOTFILES_BACKUP_DIR:-$HOME/.local/share/dotfiles/backups}"
BACKUP_STAMP="$(date +%Y%m%d-%H%M%S)"

backup_if_real() {
	target="$1"
	# Skip symlinks (already stowed) and missing files.
	if [ ! -e "$target" ] && [ ! -L "$target" ]; then
		return 0
	fi
	if [ -L "$target" ]; then
		return 0
	fi
	mkdir -p "$BACKUP_DIR"
	base="$(printf '%s' "$target" | sed "s|^$HOME/||;s|/|__|g")"
	backup="$BACKUP_DIR/${base}.$BACKUP_STAMP.bak"
	printf 'backing up %s -> %s\n' "$target" "$backup"
	mv "$target" "$backup"
}

is_omarchy_managed() {
	candidate="$1"
	for m in $OMARCHY_MANAGED; do
		case "$candidate" in
			"$m"*) return 0 ;;
		esac
	done
	return 1
}

for pkg in $PACKAGES; do
	if [ ! -d "$pkg" ]; then
		printf 'error: missing package directory: %s\n' "$pkg" >&2
		exit 1
	fi

	printf 'stowing %s\n' "$pkg"

	# Backup pass: for every repo file, move aside a conflicting real file so
	# --restow never aborts on Omarchy defaults (e.g. ~/.config/git/config,
	# ~/.config/nvim/init.lua from the LazyVim starter).
	(cd "$pkg" && find . -type f | while IFS= read -r f; do
		rel="${f#./}"
		target="$HOME/$rel"
		# Never touch Omarchy-managed paths even if a stray file lists one.
		if is_omarchy_managed "$target"; then
			printf '  skip (Omarchy-managed): %s\n' "$target"
			printf '  hint: use `omarchy theme set` / `omarchy refresh` for this file\n'
			continue
		fi
		backup_if_real "$target"
	done)

	stow --target="$HOME" --no-folding --restow "$pkg"
done

printf '\nDone. Omarchy-managed apps (terminals, tmux, starship, hypr) were left alone.\n'
printf 'Run `make check` to validate.\n'
