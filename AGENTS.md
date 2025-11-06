# Repository Guidelines

## Project Structure & Module Organization
- `start-battle-legal.sh` runs the multi-agent tmux session; keep companion assets in the repo root for predictable paths.
- `setup-legal.sh` provisions config, prompt, and `briefs/`; avoid editing generated files in-place—regenerate via setup when possible.
- `ai-config-legal.sh` stores operator-specific settings; commit only sanitized templates (`ai-config-legal.template.sh`).
- `briefs/` holds time-stamped outputs; retain latest samples for regression review, archive older ones externally.
- Documentation lives in the root (`README.md`, `QUICK_START.md`, etc.); place new guides alongside these with clear filenames.

## Build, Test, and Development Commands
- `./setup-legal.sh --help` → confirm environment options and prompt tooling.
- `./setup-legal.sh` → regenerate config/prompt artifacts; rerun after major prompt or template changes.
- `./start-battle-legal.sh` → launch agents and write `briefs/brief-<timestamp>.md`.
- `ls -lh briefs/` → verify output rotation and timestamps after each run.
- `shellcheck start-battle-legal.sh setup-legal.sh` → lint scripts before review.

## Coding Style & Naming Conventions
- Bash scripts use `#!/bin/bash`, `set -euo pipefail`, and four-space indentation within functions.
- Name helper functions with snake_case verbs (`create_prompt_interactive`); keep exported env vars uppercase with underscores.
- Favor here-doc templates for generated markdown and echo color helpers for status messaging.
- When adding files, mirror existing naming: `*-legal.sh` for executables, `*_GUIDE.md` for long-form docs.

## Testing Guidelines
- Run `./setup-legal.sh --prompt "Test"` in a temp directory to smoke-test scaffolding without overwriting active prompts.
- Execute `./start-battle-legal.sh` in tmux, then inspect the freshest brief to validate agent sections.
- Use `shellcheck` and manual dry runs in a clean shell; document any non-interactive modes you add.
- Record known limitations or manual verification steps in `briefs/` metadata when behavior changes.

## Commit & Pull Request Guidelines
- Follow Conventional Commits (`feat:`, `fix:`, `docs:`) with succinct scope, e.g., `feat: harden pre-flight checks`.
- Reference tickets or prompts in the body, summarizing observable behavior before/after.
- Include command transcripts (or summaries) from `setup`/`start` runs and note any shellcheck output.
- PRs should link updated briefs or sample snippets and flag configuration changes requiring operator action.
