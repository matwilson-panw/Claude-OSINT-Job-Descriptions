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
---

# Run: claude-osint

`claude-osint` is **not an app** — it's a Claude *skills package*: a set of
`SKILL.md` files under `skills/` (`osint-methodology`, `job-posting-techstack`
and `org-attack-surface`). There is no GUI, server, or TUI. "Running it" means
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

It checks that every `skills/*/SKILL.md` has valid YAML frontmatter with `name`/`description`/`version`/`triggers`/`sources` and ≥5 triggers, and prints a `==> PASS` / `==> FAIL` line (exit 0 / 1).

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

- **No screenshot / no window** — this repo has no visual surface. "See it run"
  means the `smoke.sh` PASS output, not a GUI.

## Troubleshooting

| Symptom | Fix |
|---|---|
| `ModuleNotFoundError: No module named 'yaml'` | `pip install pyyaml` (only the frontmatter check needs it). |
