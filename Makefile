.PHONY: install check update

install:
	./install.sh

check:
	./check.sh

update:
	./install.sh
	nvim --headless "+Lazy! sync" +qa
	nvim --headless "+MasonToolsUpdateSync" +qa
