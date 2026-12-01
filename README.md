![claude-osint banner](assets/banner.png)

# claude-osint — job-posting & org-recon fork

Claude skills for authorized external recon. Give it a company name and it finds the careers page, identifies the ATS (Lever · Greenhouse · AshbyHQ · Workable), and infers the company's tech stack from its job postings.

This is a focused fork of [elementalsouls/Claude-OSINT](https://github.com/elementalsouls/Claude-OSINT) (by **[Sachin Sharma](https://www.linkedin.com/in/sachinsharma8080/)**). The large `offensive-osint` skill was removed and its job-posting capability extracted into its own skill. See the [CHANGELOG](CHANGELOG.md).

> ⚠️ **`job-posting-techstack` must make every web lookup through the `secure_fetch` MCP tools** (`mcp__mcp-gateway__secure_fetch__fetch` / `__search`) — never `curl`, `dig`, `WebFetch` or `WebSearch`.

---

## Skills

Three skills, each in `skills/<name>/` with its own `SKILL.md` and `README.md`.

| Skill | What it does |
|---|---|
| `job-posting-techstack` | Company name → domain (Wikidata) → careers page → ATS → postings → confidence-tagged tech-stack profile. |
| `org-attack-surface` | Legal entity → owned footprint (GLEIF, EDGAR, reverse-WHOIS, RIR netblocks). Discover-only. |
| `osint-methodology` | How to think: recon pipeline, asset graph, confidence/severity rubrics, reporting templates. |

> Some skills cite sections of `offensive-osint`. That skill is **not part of this fork**; those references point to the [upstream project](https://github.com/elementalsouls/Claude-OSINT).

---

## Install

```bash
# Install all skills
git clone https://github.com/matwilson-panw/Claude-OSINT-Job-Descriptions.git
cd Claude-OSINT-Job-Descriptions
mkdir -p ~/.claude/skills
cp -r skills/* ~/.claude/skills/
```

Then ask in any Claude Code session, e.g. *"find the careers page for Acme and infer their tech stack"*. Skills auto-load on their trigger phrases.

`job-posting-techstack` needs the `secure_fetch` MCP server available in your session.

---

## Authorization

For assets you **own** or have **written authorization to assess** (red-team RoE, bug-bounty scope, ASM contracts). The skills include a soft scope-check against unverified third-party targets.

---

## Docs

[Architecture](docs/architecture.md) · [Coverage](docs/coverage.md) · [Installation](docs/installation.md) · [Usage](docs/usage.md) · [Example](examples/01-job-posting-techstack.md) · [Smoke-test prompts](tests/smoke-test-prompts.md) · [CHANGELOG](CHANGELOG.md) · [CONTRIBUTING](CONTRIBUTING.md)

---

## Credits

**Author:** [Sachin Sharma / ElementalSoul](https://github.com/elementalsouls) · **Original framework:** [SnailSploit/offensive-checklist](https://github.com/SnailSploit/offensive-checklist) (v1.x)

## License

- **Code** (Python, shell) — [MIT](LICENSE).
- **Content** (`*.md` skills, docs, rubrics) — [CC BY 4.0](LICENSE-CONTENT). Reuse freely, including commercially, as long as you credit **Sachin Sharma / Claude-OSINT** and link back to the repository.
