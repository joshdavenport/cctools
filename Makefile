BINDIR ?= $(HOME)/.local/bin

.DEFAULT_GOAL := help
.PHONY: help check lint test verify build install clean

help: ## List these commands
	@awk -F ':.*## ' '/^[a-z]+:.*## / { printf "  make %-9s %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

check: ## Typecheck
	blood check

lint: ## Lint this package (not its dependencies)
	blood lint ccgrep

test: ## Run the tests
	blood test

verify: check lint test ## Typecheck, lint and test

build: ## Build an optimised ./ccgrep
	blood build ccgrep.main -o ./ccgrep --opt 3

install: build ## Build, then install to ~/.local/bin (or BINDIR=...)
	install -d "$(BINDIR)"
	install -m 755 ccgrep "$(BINDIR)/ccgrep"

clean: ## Delete the built binary and Blood's cache
	rm -rf ccgrep .blood
