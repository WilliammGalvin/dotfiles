#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"

step() { printf '==> %s\n' "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }

step "shell syntax"
for script in install.sh bootstrap.sh check.sh; do
	sh -n "$script"
done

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

step "no host-specific absolute paths"
# The same repo is deployed on more than one machine, so paths like
# /home/<user>/... must not be committed. Use $HOME or ~ instead.
if command -v grep >/dev/null 2>&1; then
	host_paths="$(grep -rInE '/(home|Users)/[[:alnum:]_.-]+' \
		--exclude-dir=.git --exclude=check.sh . || true)"
	if [ -n "$host_paths" ]; then
		printf '%s\n' "$host_paths" | sed 's/^/    /'
		printf '    failed: replace absolute home paths with $HOME or ~\n'
		exit 1
	fi
	if git ls-files --error-unmatch fish/.config/fish/fish_variables >/dev/null 2>&1; then
		printf '    failed: fish_variables is tracked (host-specific; remove it)\n'
		exit 1
	fi
	printf '    ok: no absolute home paths or tracked fish_variables\n'
else
	printf '    skip: grep not installed\n'
fi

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
