# use bash
SHELL := /bin/bash

# target directories
local := ~/.local/bin ~/.local/share

# bin
sourcebin := $(wildcard bin/*)
targetbin := $(subst bin/,~/.local/bin/,$(sourcebin))

install: $(local) $(targetbin)

.PHONY: debug
debug:
	@echo -e '=> source bin:'
	@echo $(sourcebin)
	@echo -e '=> target bin:'
	@echo $(targetbin)

# local arborescence
~/.local/bin:
	mkdir $@

~/.local/share:
	mkdir $@

# binaires (implicit rule)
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
