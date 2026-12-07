# Use bash
SHELL := /bin/bash

# Compute target file names
sourcebin := $(wildcard bin/*)
targetbin := $(subst bin/,~/.local/bin/,$(sourcebin))

# Install
install: ~/.local/bin $(targetbin)

# Debug
.PHONY: debug
debug:
	@echo -e '=> source bin:'
	@echo $(sourcebin)
	@echo -e '=> target bin:'
	@echo $(targetbin)

# Make bin directory
~/.local/bin:
	mkdir $@

# Install all binaries
~/.local/bin/%: bin/%
	grep -qE '^#:zenscript$$' $^
	cp $^ ~/.local/bin/
	chmod 750 $@

# Clean
clean:
	grep --files-with-matches -E '^#:zenscript$$' ~/.local/bin/* | xargs -I {} rm -vf "{}"

.PHONY: coffee
coffee:
	@echo -e ' (\n  )\nc[]'
