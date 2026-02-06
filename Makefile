.PHONY: install uninstall test clean

PREFIX ?= /usr/local
BINDIR = $(PREFIX)/bin
COMPLETIONS_DIR = $(PREFIX)/share/focus-cli/completions

install:
	install -d $(DESTDIR)$(BINDIR)
	install -m 755 focus $(DESTDIR)$(BINDIR)/focus
	install -d $(DESTDIR)$(COMPLETIONS_DIR)
	install -m 644 completions/focus.bash $(DESTDIR)$(COMPLETIONS_DIR)/
	install -m 644 completions/focus.zsh $(DESTDIR)$(COMPLETIONS_DIR)/
	@echo "focus CLI installed to $(BINDIR)/focus"
	@echo "Completions installed to $(COMPLETIONS_DIR)/"
	@echo ""
	@echo "To enable completions:"
	@echo "  Bash: source $(COMPLETIONS_DIR)/focus.bash"
	@echo "  Zsh:  Add to fpath: $(COMPLETIONS_DIR)"

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/focus
	rm -rf $(DESTDIR)$(COMPLETIONS_DIR)
	@echo "focus CLI uninstalled"

test:
	./focus --version
	./focus --help
	./focus status

clean:
	rm -rf build/ dist/ *.egg-info/
	find . -type d -name __pycache__ -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
