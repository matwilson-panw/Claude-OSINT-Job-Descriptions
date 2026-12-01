---
name: run-claude-osint
description: Validate and smoke-test this claude-osint skills repo — check every SKILL.md's frontmatter and run the sync check. Use when asked to run, build, test, validate, or smoke-test claude-osint or its OSINT skills/scripts.
version: 1.1.0
triggers:
  - run claude-osint
  - build claude-osint
  - test claude-osint
  - validate claude-osint
  - smoke test claude-osint
  - validate SKILL.md frontmatter
  - sync skill content
---

# Run: claude-osint

`claude-osint` is **not an app** — it's a Claude *skills package*: a set of
`SKILL.md` files under `skills/` (the core pair is `osint-methodology` and
`job-posting-techstack`, plus the six org-grade depth skills and the
`osint-autopilot` wrapper). There is no GUI, server, or TUI. "Running it" means
the SKILL.md frontmatter parses and is complete (that's what Claude loads).

> This fork removed the upstream `offensive-osint` skill and its helper scripts
> (`secret_scan.py`, `h1_reference.py`). Those are no longer run or tested here.

The driver is **`.claude/skills/run-claude-osint/smoke.sh`**. **All paths below
are relative to the repo root.**

## Prerequisites

Python 3 with PyYAML. If `import yaml` fails:

```bash
pip install pyyaml    # or: apt-get install -y python3-yaml
```

No build step, no `npm install` — nothing to compile.

## Run (agent path) — the driver

From the repo root:

```bash
.claude/skills/run-claude-osint/smoke.sh           # exits 0 on pass
```

It runs two checks and prints a `==> PASS` / `==> FAIL` line (exit 0 / 1):

1. Every `skills/*/SKILL.md` has valid YAML frontmatter with `name`/`description`/`version`/`triggers`/`sources` and ≥5 triggers.
2. `sync-skill-content.sh --check` exits 0.

Also run the doc-count consistency check:

```bash
python3 scripts/check_doc_counts.py
```

## Run individual pieces

```bash
# Install the skills for Claude to load
cp -r skills/* ~/.claude/skills/

# Print every skill's version
grep "^version:" skills/*/SKILL.md
```

## Test

CI (`.github/workflows/lint.yml`) runs three jobs: markdown lint
(`markdownlint-cli2`), the SKILL.md frontmatter check, and `shellcheck`.
`smoke.sh` covers the frontmatter check directly. `markdownlint-cli2` and
`shellcheck` may not be installed locally; install with
`npm i -g markdownlint-cli2` / `apt-get install -y shellcheck` to reproduce
those jobs.

To exercise `job-posting-techstack` end to end, ask Claude: *"Find the careers
page for Stripe and tell me what tech stack they use."* The skill requires the
`secure_fetch` MCP tools (`mcp__mcp-gateway__secure_fetch__fetch` / `__search`)
for every web lookup.

## Gotchas

- **`sync-skill-content.sh` is a no-op in a fresh clone.** It would copy
  `osint-methodology` from `docs/full-skills/`, which **is not in the repo** —
  the script prints "⚠ Source missing … Skipping" and exits 0. The
  `skills/*/SKILL.md` files are already the full content, so you do **not**
  need to run sync after cloning. If the script isn't executable in your
  checkout, run it with `bash scripts/sync-skill-content.sh --check`.
- **No screenshot / no window** — this repo has no visual surface. "See it run"
  means the `smoke.sh` PASS output, not a GUI.

## Troubleshooting

| Symptom | Fix |
|---|---|
| `ModuleNotFoundError: No module named 'yaml'` in check [1] | `pip install pyyaml` (only the frontmatter check needs it). |
| `sync --check failed` with "permission denied" | The script lacks the exec bit: `chmod +x scripts/sync-skill-content.sh` or run it via `bash`. |
| `sync --check` shows "Source missing" | Expected — see Gotchas. Not a failure; exit code is 0. |
