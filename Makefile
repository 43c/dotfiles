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

.phony: init

init: $(MODE)
	@sudo -v
	@echo "after os specific stuff done"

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

