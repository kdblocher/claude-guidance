#!/usr/bin/env bash
# Prints the core rules. Claude Code adds a SessionStart hook's stdout to the context.
# The hook caps that context at 10,000 characters, so core.md must stay below it.
set -euo pipefail
cat "$(dirname "$0")/../core.md"
