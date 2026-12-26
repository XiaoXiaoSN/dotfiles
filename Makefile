.PHONY: all
all: neovim fish starship git tmux util-scripts


##############################
# Editor
##############################

.PHONY: neovim neovim.original vim

neovim:
	ln -sf $(CURDIR)/nvim/current $(HOME)/.config/nvim

neovim.original:
	ln -sf $(CURDIR)/nvim/original $(HOME)/.config/nvim
	$(HOME)/.config/nvim/setup.sh

vim:
	ln -sf $(CURDIR)/vim/vimrc $(HOME)/.vimrc
	$(CURDIR)/vim/setup.sh


##############################
# Shell
##############################

.PHONY: fish zsh starship

fish:
	# fish install note: https://gist.github.com/gagarine/cf3f65f9be6aa0e105b184376f765262
	ln -sf $(CURDIR)/fish $(HOME)/.config/fish
	fish -c "fisher update"
	fish_update_completions

zsh:
	# Install zsh auto-suggestions by git submodule
	git submodule update --init

	ln -sf $(CURDIR)/zsh/zshrc $(HOME)/.zshrc
	ln -sf $(CURDIR)/zsh/zsh_config $(HOME)/.config/zsh

starship:
	ln -sf $(CURDIR)/starship/starship.toml $(HOME)/.config/starship.toml


##############################
# Useful tools
##############################

.PHONY: git tmux util-scripts k9s

git:
	ln -sf $(CURDIR)/git $(HOME)/.config/git

tmux:
	## ~/.tmux.conf       Default tmux configuration file.
	## /etc/tmux.conf     System-wide configuration file.
	ln -sf $(CURDIR)/tmux/tmux.conf $(HOME)/.tmux.conf
	tmux source-file $(HOME)/.tmux.conf

util-scripts:
	ln -sf $(CURDIR)/bin $(HOME)/.bin

k9s:
	ln -sf $(CURDIR)/k9s $(HOME)/.config/k9s


##############################
# Rust
##############################

.PHONY: cargo cargo.gc

cargo:
	mkdir -p "$(HOME)/.cargo"
	@test ! -f "$(HOME)/.cargo/config.toml" || test -L "$(HOME)/.cargo/config.toml" || { echo "Back up ~/.cargo/config.toml first"; exit 1; }
	ln -sfn "$(CURDIR)/cargo/config.toml" "$(HOME)/.cargo/config.toml"

# macOS: cap the shared build-dir at 60 GiB, deleting workspaces idle for 24 hours.
# The plist is copied, not linked: launchd does not reliably load a linked plist at login.
CARGO_GC_PLIST := $(HOME)/Library/LaunchAgents/local.cargo-build-gc.plist

cargo.gc:
	mkdir -p "$(HOME)/.local/bin" "$(HOME)/.local/state/cargo-build-gc" "$(HOME)/Library/LaunchAgents"
	ln -sf "$(CURDIR)/cargo/cargo-build-gc" "$(HOME)/.local/bin/cargo-build-gc"
	sed 's#__HOME__#$(HOME)#g' "$(CURDIR)/cargo/local.cargo-build-gc.plist" > "$(CARGO_GC_PLIST)"
	plutil -lint "$(CARGO_GC_PLIST)"
	-launchctl bootout gui/$$(id -u)/local.cargo-build-gc 2>/dev/null; sleep 1
	launchctl bootstrap gui/$$(id -u) "$(CARGO_GC_PLIST)"


##############################
# Terminal emulator
##############################

.PHONY: alacritty

alacritty:
	ln -sf $(CURDIR)/alacritty $(HOME)/.config/alacritty


##############################
# Initialize macOS
##############################

.PHONY: init.macOS

init.macOS:
	$(CURDIR)/macos/init.sh


##############################
# Setup Nix
##############################

.PHONY: nix nix.home-manager

nix:
	ln -sf $(CURDIR)/nix ~/.config/nix

nix.home-manager:
	# Need to run `git add` after updating configs
	ln -sf $(CURDIR)/nixpkgs $(HOME)/.config/home-manager
	home-manager switch
