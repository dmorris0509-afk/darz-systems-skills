#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$ROOT/skills"

[[ -d "$SKILLS_DIR" ]] || { echo "Missing skills directory: $SKILLS_DIR" >&2; exit 1; }
[[ -f "$ROOT/README.md" ]] || { echo "Missing README.md" >&2; exit 1; }
[[ -f "$ROOT/AGENTS.md" ]] || { echo "Missing AGENTS.md" >&2; exit 1; }
[[ -d "$ROOT/templates" ]] || { echo "Missing templates directory" >&2; exit 1; }
[[ -f "$ROOT/registry/skills.json" ]] || { echo "Missing registry/skills.json" >&2; exit 1; }
[[ -f "$ROOT/registry/schema.json" ]] || { echo "Missing registry/schema.json" >&2; exit 1; }
[[ -f "$ROOT/registry/README.md" ]] || { echo "Missing registry/README.md" >&2; exit 1; }
[[ -f "$ROOT/registry/validate.py" ]] || { echo "Missing registry/validate.py" >&2; exit 1; }
command -v python3 >/dev/null 2>&1 || { echo "Python 3 is required for registry validation." >&2; exit 1; }

bash -n "$ROOT/install.sh"
bash -n "$ROOT/validate.sh"
bash -n "$ROOT/tests/test-install.sh"
PYTHONDONTWRITEBYTECODE=1 python3 "$ROOT/registry/validate.py" "$ROOT"
bash "$ROOT/tests/test-install.sh"
