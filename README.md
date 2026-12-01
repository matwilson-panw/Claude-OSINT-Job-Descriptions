![claude-osint banner](assets/banner.png)

# claude-osint — job-posting & org-recon fork

Claude skills for authorized external recon. Give it a company name and it finds the careers page, identifies the ATS (Lever · Greenhouse · AshbyHQ · Workable), and infers the company's tech stack from its job postings.

This is a focused fork of [elementalsouls/Claude-OSINT](https://github.com/elementalsouls/Claude-OSINT) (by **[Sachin Sharma](https://www.linkedin.com/in/sachinsharma8080/)**). The large `offensive-osint` skill was removed and its job-posting capability extracted into its own skill. See the [CHANGELOG](CHANGELOG.md).

> ⚠️ **`job-posting-techstack` must make every web lookup through the `secure_fetch` MCP tools** (`mcp__mcp-gateway__secure_fetch__fetch` / `__search`) — never `curl`, `dig`, `WebFetch` or `WebSearch`.

---

## Skills

Eight skills — the core pair plus six organization-grade depth skills. Each lives in `skills/<name>/` with its own `SKILL.md` and `README.md`.

**Core pair**

| Skill | What it does |
|---|---|
| `osint-methodology` | How to think: 6-stage recon pipeline, asset graph, confidence/severity rubrics, reporting templates. |
| `job-posting-techstack` | Company name → domain (Wikidata) → careers page → ATS → postings → confidence-tagged tech-stack profile. |

**Organization-grade depth**

The six skills that lift the library to enterprise attack-surface reasoning.

| Skill | What it does |
|---|---|
| `org-attack-surface` | Legal entity → owned footprint (GLEIF, EDGAR, reverse-WHOIS, RIR netblocks). Discover-only. |
| `email-domain-security` | Email spoofability verdict + SPF supply-chain analysis. |
| `exposure-risk-quantification` | FAIR risk score (0–100, A–F), $-loss model, board one-pager. |
| `continuous-exposure-monitoring` | Re-scan/diff loop, CTI chatter, finding lifecycle, alert outbox. |
| `cloud-saas-exposure` | Bucket ownership-gated severity, AWS account-ID decode, dependency confusion, K8s/CI fingerprints. |
| `identity-provider-recon` | Tenant/federation mapping and user-enumeration oracle, with a hard enumeration boundary. |

`osint-autopilot` is an orchestration wrapper and isn't counted in the library.

> Several depth skills cite sections of `offensive-osint`. That skill is **not part of this fork**; those references point to the [upstream project](https://github.com/elementalsouls/Claude-OSINT).

---

## Install

```bash
# Install all 8 skills
git clone https://github.com/matwilson-panw/Claude-OSINT-Job-Descriptions.git
cd Claude-OSINT-Job-Descriptions
mkdir -p ~/.claude/skills
cp -r skills/* ~/.claude/skills/
```

Then ask in any Claude Code session, e.g. *"find the careers page for Acme and infer their tech stack"*. Skills auto-load on their trigger phrases. For just the recon backbone, copy only `osint-methodology` and `job-posting-techstack`.

`job-posting-techstack` needs the `secure_fetch` MCP server available in your session.

---

## Authorization

For assets you **own** or have **written authorization to assess** (red-team RoE, bug-bounty scope, ASM contracts). All eight skills include a soft scope-check against unverified third-party targets, and the depth skills carry explicit hard boundaries (e.g. `identity-provider-recon` stops at user *enumeration* — never password spray or credential submission).

---

## Docs

[Architecture](docs/architecture.md) · [Coverage](docs/coverage.md) · [Installation](docs/installation.md) · [Usage](docs/usage.md) · [Example](examples/01-job-posting-techstack.md) · [Smoke-test prompts](tests/smoke-test-prompts.md) · [CHANGELOG](CHANGELOG.md) · [CONTRIBUTING](CONTRIBUTING.md)

---

## Credits

**Author:** [Sachin Sharma / ElementalSoul](https://github.com/elementalsouls) · **Original framework:** [SnailSploit/offensive-checklist](https://github.com/SnailSploit/offensive-checklist) (v1.x)

## License

- **Code** (Python, shell) — [MIT](LICENSE).
- **Content** (`*.md` skills, docs, rubrics) — [CC BY 4.0](LICENSE-CONTENT). Reuse freely, including commercially, as long as you credit **Sachin Sharma / Claude-OSINT** and link back to the repository.
