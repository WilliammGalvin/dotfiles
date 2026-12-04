#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"

step() { printf '==> %s\n' "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }

step "shell syntax"
sh -n install.sh bootstrap.sh check.sh

step "fish syntax"
if have fish; then
	fish -n fish/.config/fish/config.fish
else
	printf '    skip: fish not installed\n'
fi

step "lua syntax"
if have luac; then
	find nvim -name '*.lua' -print0 | xargs -0 -n1 luac -p
else
	printf '    skip: luac not installed\n'
fi

step "stow simulation (safe packages only)"
if have stow; then
	for pkg in environment fish git nvim; do
		if [ ! -d "$pkg" ]; then
			printf '    error: missing package directory: %s\n' "$pkg"
			exit 1
		fi
		stow --simulate --no-folding --target="$HOME" --restow "$pkg" >/dev/null 2>&1 || {
			printf '    note: %s would conflict; install.sh will back up real files first\n' "$pkg"
		}
	done
else
	printf '    skip: stow not installed\n'
fi

step "no Omarchy-managed packages in repo"
# These configs belong to Omarchy (theming via `omarchy theme set`). They must
# not come back as stow packages.
for forbidden in alacritty kitty starship tmux; do
	if [ -e "$forbidden" ]; then
		printf '    failed: %s/ exists but is Omarchy-managed (remove it)\n' "$forbidden"
		exit 1
	fi
done
printf '    ok: alacritty/kitty/starship/tmux absent\n'

step "Omarchy integration"
if have omarchy; then
	# Our configs must not shadow Omarchy theme files.
	if [ -f "$HOME/.config/alacritty/alacritty.toml" ]; then
		if grep -q "omarchy/current/theme/alacritty.toml" "$HOME/.config/alacritty/alacritty.toml" 2>/dev/null; then
			printf '    ok: alacritty imports Omarchy theme\n'
		else
			printf '    warning: ~/.config/alacritty/alacritty.toml does not import Omarchy theme\n'
			printf '    hint: run `omarchy refresh config alacritty/alacritty.toml`\n'
		fi
	else
		printf '    skip: no alacritty config in HOME\n'
	fi
	if [ -f "$HOME/.config/kitty/kitty.conf" ]; then
		if grep -q "omarchy/current/theme/kitty.conf" "$HOME/.config/kitty/kitty.conf" 2>/dev/null; then
			printf '    ok: kitty includes Omarchy theme\n'
		else
			printf '    warning: ~/.config/kitty/kitty.conf does not include Omarchy theme\n'
			printf '    hint: run `omarchy refresh config kitty/kitty.conf`\n'
		fi
	else
		printf '    skip: no kitty config in HOME\n'
	fi
else
	printf '    skip: omarchy not installed (non-Omarchy machine)\n'
fi

step "neovim startup"
if have nvim; then
	timeout 60 nvim --headless "+qa" >/dev/null 2>&1
else
	printf '    skip: nvim not installed\n'
fi

printf '\nall checks passed\n'
