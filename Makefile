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
	find ~/.local/bin -mindepth 1 -maxdepth 1 -type f -exec grep -lE '^#:zenscript$$' {} \; | xargs -I {} rm -vf "{}"

.PHONY: coffee
coffee:
	@echo -e ' (\n  )\nc[]'
