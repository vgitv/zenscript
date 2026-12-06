# use bash
SHELL := /bin/bash

# target directories
local := ~/.local/bin ~/.local/share ~/.local/state ~/.local/src ~/.local/lib

# bin
sourcebin := $(wildcard bin/*)
targetbin := $(subst bin/,~/.local/bin/,$(sourcebin))

# lib
sourcelib := $(wildcard lib/*)
targetlib := $(subst lib/,~/.local/lib/,$(sourcelib))

install: $(local) $(targetbin) $(targetlib)

.PHONY: print
print:
	@echo 'local:'
	@echo $(local)
	@echo -e '\nsource bin:'
	@echo $(sourcebin)
	@echo -e '\ntarget bin:'
	@echo $(targetbin)
	@echo -e '\nsource css:'
	@echo $(sourcecss)
	@echo -e '\ntarget css:'
	@echo $(targetcss)

# local arborescence
~/.local/bin:
	mkdir $@

~/.local/share:
	mkdir $@

~/.local/state:
	mkdir $@

~/.local/src:
	mkdir $@

~/.local/lib:
	mkdir $@

# binaires (implicit rule)
~/.local/bin/%: bin/%
	grep -qE '^#:zenscript$$' $^
	cp $^ ~/.local/bin/
	chmod 750 $@

# lib (implicit rule)
~/.local/lib/%: lib/%
	cp $^ ~/.local/lib/ && chmod 640 $@

# remove all file targets but not directories
clean:
	grep --files-with-matches -E '^#:zenscript$$' ~/.local/bin/* | xargs -I {} rm -vf "{}"
	rm -f $(targetlib)

.PHONY: coffee
coffee:
	@echo -e ' (\n  )\nc[]'
