SHELL := /bin/bash

INSTALL_DIRS ?= \
	$(HOME)/.agents/ \
	$(HOME)/.claude/ \
	$(HOME)/.codex/ \
	$(HOME)/.gemini/antigravity-cli/ \
	$(HOME)/.vibe/

# Preserve the original single-directory command-line override.
ifneq ($(origin INSTALL_DIR), undefined)
INSTALL_DIRS := $(INSTALL_DIR)
endif

SHINYSKILLS ?= shinyskills
SHINYSKILLS_VERSION := 0.2.0

.PHONY: clean copy-references build install sources validate install-shinyskills print-shinyskills-version

# Declare only the shared references each skill needs.  Paths are relative to
# the top-level references/ directory and are preserved in the packaged skill.
REFERENCE_SKILLS := writing-issues-for-features writing-issues-for-bugs writing-prs reviewing-prs resolving-pr-feedback writing-technical-docs pairing-with-adhd executing-plans
writing-issues-for-features_REFERENCES := forge-cli.md issue-guidelines.md word-swaps.md
writing-issues-for-bugs_REFERENCES := forge-cli.md issue-guidelines.md word-swaps.md
writing-prs_REFERENCES := forge-cli.md word-swaps.md
reviewing-prs_REFERENCES := forge-cli.md
resolving-pr-feedback_REFERENCES := forge-cli.md
writing-technical-docs_REFERENCES := word-swaps.md
pairing-with-adhd_REFERENCES := word-swaps.md
executing-plans_REFERENCES := decision-log-template.tsv

REFERENCE_OUTPUTS := $(foreach skill,$(REFERENCE_SKILLS),$(addprefix output/skills/$(skill)/references/,$($(skill)_REFERENCES)))

# Globs (relative to each skill) left out of distributable packages.
PACKAGE_EXCLUDES := CHANGELOG.md README.md LICENSE* *.test.*

PROVENANCE_MARKER := https://github.com/bjester/skills/blob/main/LICENSE

clean:
	rm -rf output

copy-references: $(REFERENCE_OUTPUTS)

build: clean
	mkdir -p output/skills/
	rsync -a $(foreach pattern,$(PACKAGE_EXCLUDES),--exclude='$(pattern)') skills/ output/skills/
	$(MAKE) copy-references

install: build
	set -e; \
	for install_dir in $(INSTALL_DIRS); do \
		mkdir -p "$$install_dir/skills"; \
		for skill_path in output/skills/*/; do \
			skill_name="$$(basename "$$skill_path")"; \
			rsync --progress -ah --delete "$$skill_path" "$$install_dir/skills/$$skill_name/"; \
		done; \
		for skill_md in "$$install_dir"/skills/*/SKILL.md; do \
			[ -f "$$skill_md" ] || continue; \
			skill_dir="$$(dirname "$$skill_md")"; \
			skill_name="$$(basename "$$skill_dir")"; \
			if [ ! -d "output/skills/$$skill_name" ] && \
				awk 'NR==1 && !/^---$$/{exit} NR>1 && /^---$$/{exit} NR>1' "$$skill_md" | grep -qxF 'license: MIT - $(PROVENANCE_MARKER)'; then \
				echo "Removed retired skill: $$skill_dir"; \
				rm -rf "$$skill_dir"; \
			fi; \
		done; \
	done

install-shinyskills:
	cargo install --git https://github.com/bjester/shinyskills.git --tag v$(SHINYSKILLS_VERSION) --locked

print-shinyskills-version:
	@echo $(SHINYSKILLS_VERSION)

validate: build
	@actual="$$($(SHINYSKILLS) --version 2>/dev/null)"; \
	if [ "$$actual" != "shinyskills $(SHINYSKILLS_VERSION)" ]; then \
		echo "error: need shinyskills $(SHINYSKILLS_VERSION), found '$${actual:-none}'. Run: make install-shinyskills" >&2; \
		exit 1; \
	fi
	$(SHINYSKILLS) validate-staged output/skills/*/SKILL.md

sources:
	mkdir -p sources/
	$(MAKE) sources/agent-rules-books \
		sources/agent-skills \
		sources/agentic-awesome-skills \
		sources/cursor-plugins \
		sources/google-skills \
		sources/gt-cli \
		sources/i-have-adhd \
		sources/le-skills \
		sources/mattpocock-skills \
		sources/modern-web-guidance \
		sources/security-audit-skill \
		sources/SimpleEnglish \
		sources/superpowers

sources/agent-rules-books:
	git clone git@github.com:ciembor/agent-rules-books.git $@

sources/agent-skills:
	git clone git@github.com:addyosmani/agent-skills.git $@

sources/agentic-awesome-skills:
	git clone git@github.com:sickn33/agentic-awesome-skills.git $@

sources/cursor-plugins:
	git clone git@github.com:cursor/plugins.git $@

sources/google-skills:
	git clone git@github.com:google/skills.git $@

sources/gt-cli:
	git clone https://gitea.com/gitea/cli.git $@

sources/i-have-adhd:
	git clone git@github.com:ayghri/i-have-adhd.git $@

sources/le-skills:
	git clone git@github.com:learningequality/le-skills.git $@

sources/mattpocock-skills:
	git clone git@github.com:mattpocock/skills.git $@

sources/modern-web-guidance:
	git clone git@github.com:GoogleChrome/modern-web-guidance-src.git $@

sources/security-audit-skill:
	git clone git@github.com:cloudflare/security-audit-skill.git $@

sources/SimpleEnglish:
	git clone git@github.com:AminBlg/SimpleEnglish.git $@

sources/superpowers:
	git clone git@github.com:obra/superpowers.git $@

define MAKE_REFERENCE_RULE
output/skills/$(1)/references/$(2): references/$(2)
	mkdir -p $$(@D)
	cp $$< $$@
endef

$(foreach skill,$(REFERENCE_SKILLS),$(foreach reference,$($(skill)_REFERENCES),$(eval $(call MAKE_REFERENCE_RULE,$(skill),$(reference)))))
