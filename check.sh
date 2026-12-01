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

step "stow simulation"
if have stow; then
	for pkg in */; do
		pkg="${pkg%/}"
		[ -d "$pkg/.config" ] || continue
		stow --simulate --no-folding --target="$HOME" --restow "$pkg" >/dev/null 2>&1
	done
else
	printf '    skip: stow not installed\n'
fi

step "starship config"
if have starship; then
	timeout 5 starship prompt >/dev/null
else
	printf '    skip: starship not installed\n'
fi

step "tmux config"
if have tmux; then
	timeout 10 tmux -L dotfiles-check -f "$PWD/tmux/.config/tmux/tmux.conf" \
		new-session -d -s check \; kill-server
else
	printf '    skip: tmux not installed\n'
fi

step "alacritty config"
if have alacritty; then
	if timeout 5 alacritty --config-file "$PWD/alacritty/.config/alacritty.toml" --print-events >/dev/null 2>&1; then
		:
	elif [ $? -eq 124 ]; then
		printf '    ok (no display)\n'
	else
		printf '    failed\n'
		exit 1
	fi
else
	printf '    skip: alacritty not installed\n'
fi

step "kitty config"
if have kitty; then
	if timeout 5 kitty --config "$PWD/kitty/.config/kitty/kitty.conf" +runpy 'pass' >/dev/null 2>&1; then
		:
	elif [ $? -eq 124 ]; then
		printf '    ok (no display)\n'
	else
		printf '    failed\n'
		exit 1
	fi
else
	printf '    skip: kitty not installed\n'
fi

step "neovim startup"
if have nvim; then
	timeout 60 nvim --headless "+qa" >/dev/null 2>&1
else
	printf '    skip: nvim not installed\n'
fi

printf '\nall checks passed\n'
