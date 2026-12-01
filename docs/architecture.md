# Architecture

Three skills, each small with its own trigger vocabulary:

| Skill | Mode | Role |
|---|---|---|
| `osint-methodology` | "I have a target. How do I approach it?" | Strategic + procedural: pipeline, asset graph, rubrics, reporting. |
| `job-posting-techstack` | "I have a company name. Find its careers page and infer its stack." | One focused technique, end to end. |
| `org-attack-surface` | "Whose assets are these, really?" | Legal entity → owned footprint. Discover-only. |

> **Fork note.** Upstream ([elementalsouls/Claude-OSINT](https://github.com/elementalsouls/Claude-OSINT), v2.2) shipped a ~4,500-line `offensive-osint` arsenal plus several more depth skills. None are in this fork; `§` references to them in the remaining skills point upstream.

`job-posting-techstack` and `osint-methodology` are complementary: methodology supplies confidence rules and the asset-graph discipline, the job-posting skill supplies the runnable steps. **Every web lookup in `job-posting-techstack` goes through the `secure_fetch` MCP tools** (`mcp__mcp-gateway__secure_fetch__fetch` / `__search`).

## Confidence model

Every assertion carries a level:

- **TENTATIVE** — one source or an inferred pattern. Job-posting evidence alone is always TENTATIVE.
- **FIRM** — two or more sources, or direct observation.
- **CONFIRMED** — verified, with independent corroboration.

Upgrade rules per asset type are in `osint-methodology` §2.1.

## Severity model

Severity is operational and example-anchored (CRITICAL · HIGH · MEDIUM · LOW · INFO). The rubric is `osint-methodology` §9, with escalation rules for special cases.

## Detectability model

Every probe is tagged **LOW** (passive sources), **MEDIUM** (targeted probes) or **HIGH** (active scans). Back-off guidance when you hit defenses is in `osint-methodology` §6.4.

## Output schema

```yaml
Finding:
  id:           <stable hash or UUID>
  module:       <technique that discovered it>
  asset_key:    <typed asset key, e.g. sub:api.example.com>
  category:     <e.g. SSO_EXPOSURE>
  severity:     critical | high | medium | low | info
  confidence:   confirmed | firm | tentative
  title:        <one line>
  description:  <2-5 sentences>
  evidence:
    url:        <where it was found>
    timestamp:  <UTC ISO8601>
    sha256:     <hash of any artifact>
    raw:        <truncated to 2 KiB>
  references:   [<CVE / advisory / vendor doc>]
  remediation:  <action the asset owner can take>
```

`job-posting-techstack` emits a lighter `Tech_inferred` record (product, category, source, confidence, posting date, required-or-nice).

## Versioning

Semantic versioning; the `version:` in each SKILL.md frontmatter is authoritative. Current: `osint-methodology` **2.3**, `job-posting-techstack` **1.0**, `org-attack-surface` **1.0**. Section renumbering is a MAJOR change; after any renumber, re-check cross-references.

## Deliberately excluded

Active exploitation, post-exploitation, Active Directory attacks, malware/C2/EDR evasion, real PII or breach-corpus content, defensive detection content, and business templates (pricing/NDA/SOW). These are intentional: a focused tool, not a textbook.
