.PHONY: install check sync update

install:
	./install.sh

check:
	./check.sh

# Pull the latest config and re-stow it. Used on machines that already have
# the repo cloned (e.g. the laptop); the first install is ./bootstrap.sh.
sync:
	git pull --ff-only
	./install.sh
	@printf '\nSynced. Reload fish with `exec fish`; restart Neovim to apply.\n'

update:
	./install.sh
	nvim --headless "+Lazy! sync" +qa
	nvim --headless "+MasonToolsUpdateSync" +qa
