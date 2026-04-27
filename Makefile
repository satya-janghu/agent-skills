.PHONY: help new validate sync list clean

help:
	@echo "Targets:"
	@echo "  make new SKILL=<name> DESC=\"<description>\"   scaffold a new skill"
	@echo "  make validate                                  validate every skill"
	@echo "  make sync SKILL=<name>                         copy a skill to ~/.agents/skills/ for live testing"
	@echo "  make list                                      list all skills in this repo"
	@echo "  make clean                                     remove .DS_Store and other junk files"

new:
	@if [ -z "$(SKILL)" ]; then echo "Error: SKILL=<name> is required"; exit 1; fi
	@if [ -z "$(DESC)" ]; then echo "Error: DESC=\"<description>\" is required"; exit 1; fi
	@./scripts/new-skill.sh "$(SKILL)" "$(DESC)"

validate:
	@./scripts/validate.sh

sync:
	@if [ -z "$(SKILL)" ]; then echo "Error: SKILL=<name> is required"; exit 1; fi
	@./scripts/sync-live.sh "$(SKILL)"

list:
	@./scripts/validate.sh --list

clean:
	@find . -name '.DS_Store' -delete
	@echo "cleaned .DS_Store files"
