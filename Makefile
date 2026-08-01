# get system info
#   UNAME_S : kernel
#     Linux, Darwin
#     WSL shows 'Linux'.
#   UNAME_M : architecture
#     arm64, x86-64
#   UNAME_N : machine name
#     devbox
UNAME_S := $(shell uname -s)
UNAME_M := $(shell uname -m)
UNAME_N := $(shell uname -n)

$(info === INIT ===)
$(info UNAME_S = $(UNAME_S))
$(info UNAME_M = $(UNAME_M))
$(info UNAME_N = $(UNAME_N))

ifeq ($(UNAME_S),Darwin)
MODE := macos
else
ifeq ($(UNAME_S),Linux)
MODE := linux
endif
endif

$(info )
$(info MODE set to $(MODE))
$(info )

DOTFILES := $(CURDIR)
XDG := $(HOME)/.config
BAK := $(DOTFILES)/bak/$(shell date +%Y%m%d-%H%M%S)

define link_to
if [ -L "$(2)" ]; then rm "$(2)"; elif [ -e "$(2)" ]; then mkdir -p $(BAK) && mv "$(2)" $(BAK)/; fi; ln -s $(1) $(2)
endef

.phony: init link

init: $(MODE) link
	@sudo -v
	@echo "after os specific stuff done"

link:
	@mkdir -p $(XDG)
	@$(call link_to,$(DOTFILES)/.zshenv,$(HOME)/.zshenv)
	@$(call link_to,$(DOTFILES)/zsh,$(XDG)/zsh)
	@$(call link_to,$(DOTFILES)/tmux,$(XDG)/tmux)
	@$(call link_to,$(DOTFILES)/commons-sh,$(XDG)/commons-sh)
	@$(call link_to,$(DOTFILES)/starship/starship.toml,$(XDG)/starship.toml)

macos: brew
	@echo "TARGET macos"

brew:
ifeq ($(shell which brew),)
	@echo "brew not installed"
else
	@echo "brew is already installed, skipping installation."
endif


linux:
	@echo "linux init..."

