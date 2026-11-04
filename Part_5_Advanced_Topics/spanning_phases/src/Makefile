.DEFAULT_GOAL := all
.PHONY: all default check comp compile run clean help

GOALS = $(if $(MAKECMDGOALS),$(MAKECMDGOALS),all)

all default check comp compile run clean help:
	$(MAKE) -C ../run $(GOALS)
