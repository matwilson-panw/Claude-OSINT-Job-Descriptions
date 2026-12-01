# `job-posting-techstack` skill

Given just a company name, find its careers page and ATS board, then infer its internal tech stack from public job postings (Lever · Greenhouse · AshbyHQ · Workable, plus LinkedIn, Indeed, Glassdoor, Wellfound, BuiltIn and careers pages).

> **All web lookups must go through the `secure_fetch` MCP tools** (`secure_fetch__fetch` and `secure_fetch__search`). No `curl`, `dig`, `WebFetch` or `WebSearch`.

| Field | Value |
|---|---|
| Name | `job-posting-techstack` |
| Version | 1.0 |
| Origin | Extracted from upstream offensive-osint (not included in this fork) §42; Wikidata recipe from `org-attack-surface` §7.4; prefix sweep adapted from upstream offensive-osint §16.24 |

## When this skill triggers

`job posting tech stack`, `job posting analysis`, `infer tech stack from job postings`, `ATS recon`, `lever greenhouse ashby workable`, `careers page recon`, `find careers page`, `find company jobs board`, `company name to careers page`.

## What it covers

1. **Resolve the domain** — Wikidata SPARQL (`P856`), search fallback, confirmation.
2. **Find the careers page** — common paths, careers-only prefix sweep (HTTP, no DNS), search, Wayback.
3. **Identify the ATS** — host patterns and slug rules.
4. **Pull postings** — ATS JSON endpoints with size discipline.
5. **Sources** — ATS and job-board URL patterns.
6. **What to extract** — required/nice-to-have tech, vendors, codenames, team size, locations, cloud posture, compliance frameworks.
7. **Tooling** — `secure_fetch` and manual review.
8. **Output** — `Tech_inferred` schema with confidence and a target tech-stack profile.

## Install

Copy `SKILL.md` into your Claude skills directory, e.g. `~/.claude/skills/job-posting-techstack/SKILL.md`.
