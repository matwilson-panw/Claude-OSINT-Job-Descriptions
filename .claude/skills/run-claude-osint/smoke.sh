#!/usr/bin/env bash
# smoke.sh — driver for the claude-osint skills repo.
#
# This repo is a *skills package*, not an app: its product is two SKILL.md
# files plus two runnable Python helpers. "Running" it means validating the
# SKILL.md frontmatter (what Claude loads) and exercising the helpers the
# way CI does. This driver does exactly that, in one shot.
#
# Usage (run from the repo root):
#   .claude/skills/run-claude-osint/smoke.sh
#
# Exit codes: 0 = all required checks passed; 1 = a required check failed.
set -uo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$REPO_ROOT" || { echo "FAIL: cannot cd to repo root $REPO_ROOT" >&2; exit 1; }

fail=0
pass() { printf '  \033[32m✓\033[0m %s\n' "$1"; }
bad()  { printf '  \033[31m✗ %s\033[0m\n' "$1"; fail=1; }

echo "==> claude-osint smoke  (repo: $REPO_ROOT)"

# 1. SKILL.md frontmatter is valid + complete (this is what Claude loads).
echo "[1] SKILL.md frontmatter validation"
for skill in skills/*/SKILL.md; do
  python3 - "$skill" <<'PY'
import sys, yaml
skill = sys.argv[1]
content = open(skill).read()
if not content.startswith("---"):
    print(f"FAIL no-frontmatter {skill}"); sys.exit(1)
data = yaml.safe_load(content[3:content.index("---", 3)])
for r in ("name", "description", "version", "triggers", "sources"):
    if r not in data:
        print(f"FAIL missing-{r} {skill}"); sys.exit(1)
if not isinstance(data["triggers"], list) or len(data["triggers"]) < 5:
    print(f"FAIL <5-triggers {skill}"); sys.exit(1)
print(f"OK {data['name']} v{data['version']} triggers={len(data['triggers'])}")
PY
  # shellcheck disable=SC2181
  if [ $? -eq 0 ]; then pass "$skill"; else bad "$skill frontmatter"; fi
done

# 2. sync-skill-content.sh --check runs cleanly (no-op without docs/full-skills/).
echo "[2] sync-skill-content.sh --check"
if ./scripts/sync-skill-content.sh --check >/dev/null 2>&1; then
  pass "sync --check exited 0"
else
  bad "sync --check failed"
fi

echo
if [ "$fail" -eq 0 ]; then echo "==> PASS"; else echo "==> FAIL"; fi
exit "$fail"
