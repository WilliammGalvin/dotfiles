#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"

if ! command -v stow >/dev/null 2>&1; then
	printf 'error: GNU stow is not installed\n' >&2
	exit 1
fi

for pkg in alacritty environment fish git kitty nvim starship tmux; do
	if [ ! -d "$pkg" ]; then
		printf 'error: missing package directory: %s\n' "$pkg" >&2
		exit 1
	fi
	printf 'stowing %s\n' "$pkg"
	stow --target="$HOME" --no-folding --restow "$pkg"
done
