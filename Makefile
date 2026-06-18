# SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
#
# SPDX-License-Identifier: GPL-3.0-or-later

GUILE ?= guile
GUIX ?= guix
EMACS ?= emacs
PRE_INST_ENV := $(CURDIR)/pre-inst-env

RUN_GUILE = $(PRE_INST_ENV) $(GUILE) -L $(CURDIR) -c
RUN_GUIX_REPL = $(PRE_INST_ENV) $(GUIX) repl \
  -L $(CURDIR)/modules \
  -L $(CURDIR)

LINE_LENGTH_LIMIT ?= 80

DIRECT_TEST_EXPR = \
  (use-modules (tests all)) (exit (if (run-all-tests) 0 1))
GUIX_TEST_EXPR = \
  (use-modules (tests all guix)) \
  (exit (if (run-all-guix-tests) 0 1))
GUIX_BUILD_TEST_EXPR = \
  (use-modules (tests all guix-build)) \
  (exit (if (run-all-guix-build-tests) 0 1))
CRAFT_TEST_EXPR = \
  (use-modules (tests craft)) \
  (exit (if (run-craft-tests) 0 1))
CRAFT_GUIX_TEST_EXPR = \
  (use-modules (tests craft guix)) \
  (exit (if (run-craft-guix-tests) 0 1))
CRAFT_GUIX_BUILD_TEST_EXPR = \
  (use-modules (tests craft guix-build)) \
  (exit (if (run-craft-guix-build-tests) 0 1))
TEST_LOG_DIR = $(CURDIR)/tests/logs
SCHEME_FILES := $(shell find . \
  -path './.git' -prune -o \
  -path './modules/muyu/packages/rust-crates.scm' -prune -o \
  -name '*.scm' -print | sort)

.PHONY: check check-direct check-guix check-guix-build check-all \
        check-craft check-craft-guix check-craft-guix-build \
        format format-scheme check-format-scheme check-format-protection \
        warn-line-length check-line-length

check: check-direct check-guix

check-all: check-direct check-guix check-guix-build

check-direct:
	mkdir -p $(TEST_LOG_DIR) && cd $(TEST_LOG_DIR) && \
	  $(RUN_GUILE) '$(DIRECT_TEST_EXPR)'

check-guix:
	mkdir -p $(TEST_LOG_DIR) && cd $(TEST_LOG_DIR) && \
	  printf '%s\n' '$(GUIX_TEST_EXPR)' \
	  | $(RUN_GUIX_REPL)

check-guix-build:
	mkdir -p $(TEST_LOG_DIR) && cd $(TEST_LOG_DIR) && \
	  printf '%s\n' '$(GUIX_BUILD_TEST_EXPR)' \
	  | RUN_GUIX_BUILD=1 $(RUN_GUIX_REPL)

check-craft:
	mkdir -p $(TEST_LOG_DIR) && cd $(TEST_LOG_DIR) && \
	  $(RUN_GUILE) '$(CRAFT_TEST_EXPR)'


check-craft-guix:
	mkdir -p $(TEST_LOG_DIR) && cd $(TEST_LOG_DIR) && \
	  printf '%s\n' '$(CRAFT_GUIX_TEST_EXPR)' \
	  | $(RUN_GUIX_REPL)

check-craft-guix-build:
	mkdir -p $(TEST_LOG_DIR) && cd $(TEST_LOG_DIR) && \
	  printf '%s\n' '$(CRAFT_GUIX_BUILD_TEST_EXPR)' \
	  | RUN_GUIX_BUILD=1 $(RUN_GUIX_REPL)

format: format-scheme

format-scheme:
	$(EMACS) --quick --batch \
	  --script scripts/format-scheme.el \
	  $(SCHEME_FILES)

check-format-scheme:
	git diff --quiet --exit-code
	$(MAKE) format-scheme
	git diff --exit-code

check-format-protection:
	$(EMACS) --quick --batch \
	  --script scripts/test-format-protection.el

warn-line-length:
	$(GUILE) scripts/check-line-length.scm \
	  --limit $(LINE_LENGTH_LIMIT) \
	  $(SCHEME_FILES)

check-line-length:
	$(GUILE) scripts/check-line-length.scm \
	  --strict \
	  --limit $(LINE_LENGTH_LIMIT) \
	  $(SCHEME_FILES)
