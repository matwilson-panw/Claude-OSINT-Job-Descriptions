![claude-osint banner](assets/banner.png)

# claude-osint — job-posting & org-recon fork

> **8 Claude skills** · company name → careers page → ATS → tech-stack profile · organization-grade attack-surface depth skills. Drop-in `SKILL.md` files for authorized red-team, bug-bounty and ASM engagements.

This is a focused fork of [elementalsouls/Claude-OSINT](https://github.com/elementalsouls/Claude-OSINT) (originally by **[Sachin Sharma](https://www.linkedin.com/in/sachinsharma8080/)**). The large `offensive-osint` "arsenal" skill has been **removed**; its **Job posting tech-stack analysis** capability (Lever · Greenhouse · AshbyHQ · Workable) was extracted into a standalone skill and extended with careers-page discovery. See the [CHANGELOG](CHANGELOG.md).

> ⚠️ **All web lookups made by `job-posting-techstack` must go through the `secure_fetch` MCP tools** (`mcp__mcp-gateway__secure_fetch__fetch` and `__search`) — never `curl`, `dig`, `WebFetch` or `WebSearch`.

---

## What is this?

`claude-osint` is a library of skills for the [Claude skills system](https://docs.claude.com/en/docs/claude-code/skills). Each skill is a structured `SKILL.md` file that primes Claude with expert-level methodology for one part of the external recon problem.

**The core pair:**

- **`osint-methodology`** - *how to think.* Strategic + procedural. Asset-graph discipline, severity rubric, time budgeting, identity-fabric mapping, deliverable templates.
- **`job-posting-techstack`** - *the focused recon capability.* Given only a company name: resolve the official domain (Wikidata SPARQL), find the careers page, identify the ATS (Lever · Greenhouse · AshbyHQ · Workable), pull postings, and infer the internal tech stack with confidence-tagged output. Every lookup runs through `secure_fetch`.

**Six organization-grade depth skills — enterprise-scale attack-surface reasoning:**

- **`org-attack-surface`** - legal entity → owned footprint (GLEIF org-tree, org-first RIR "dark netblock" recall, ASN hyperscaler-scope guard). Discover-only.
- **`email-domain-security`** - composite spoofability verdict (envelope vs header-From; SPF `-all` alone ≠ spoof-proof) + SPF supply-chain analysis.
- **`exposure-risk-quantification`** - FAIR 0–100 + A–F risk score, $-denominated loss model, board one-pager, ownership/proof honesty caps.
- **`continuous-exposure-monitoring`** - re-scan/diff loop + CTI/ransomware chatter + finding-lifecycle FP discipline + durable alert outbox.
- **`cloud-saas-exposure`** - bucket ownership-gated severity + offline AWS account-ID decode + dependency-confusion confirmation + K8s/CI fingerprint.
- **`identity-provider-recon`** - tenant/federation mapping + pre-auth user-enumeration oracle + name×pattern login synthesis, with a hard enumeration boundary.

There is also `osint-autopilot`, an orchestration wrapper (not counted in the 8-skill library).

> **Note on `offensive-osint` references.** Several depth skills cite sections of `offensive-osint` (e.g. "§16.14"). That skill is **not part of this fork**; those references point to the [upstream project](https://github.com/elementalsouls/Claude-OSINT).

---

## Structure

```
claude-osint/
├── skills/
│   ├── osint-methodology/SKILL.md            # how to think
│   ├── job-posting-techstack/SKILL.md        # company name → careers page → ATS → tech stack
│   ├── org-attack-surface/SKILL.md           # legal entity → owned footprint
│   ├── email-domain-security/SKILL.md        # spoofability + SPF supply-chain
│   ├── exposure-risk-quantification/SKILL.md # FAIR $ risk score + board one-pager
│   ├── continuous-exposure-monitoring/SKILL.md # re-scan/diff + CTI chatter
│   ├── cloud-saas-exposure/SKILL.md          # cloud + supply-chain depth
│   ├── identity-provider-recon/SKILL.md      # tenant/federation + user-enum
│   └── osint-autopilot/                      # orchestration wrapper
├── docs/                                     # architecture · coverage · install · usage
├── examples/                                 # job-posting tech-stack walk-through
├── tests/smoke-test-prompts.md               # self-evaluation prompts
└── assets/banner.png
```

Each skill directory is self-contained (its own `SKILL.md` + `README.md`). Drop into `~/.claude/skills/` and Claude auto-triggers on relevant phrases.

---

## Skill Index

### Job Posting & Careers Recon

| Capability | Skill |
|---|---|
| Company name → official domain (Wikidata SPARQL `P856` · web-search fallback · homepage confirmation) | job-posting-techstack |
| Careers-page discovery (common paths · robots/sitemap · careers-only prefix sweep over HTTP · search dorks · Wayback CDX) | job-posting-techstack |
| ATS identification + slug rules (Lever · Greenhouse · AshbyHQ · Workable) and public JSON endpoints with size discipline | job-posting-techstack |
| Job posting tech-stack analysis (what to extract · `Tech_inferred` schema · confidence levels · stack profile) | job-posting-techstack |
| Mandatory `secure_fetch` handling (untrusted content · render retry · truncation · blocked URLs) | job-posting-techstack |

### Organization-Grade Depth

The six skills that lift the library from single-target recon to enterprise attack-surface reasoning.

| Capability | Skill |
|---|---|
| Legal-entity → owned-footprint attribution (GLEIF org-tree by exact LEI · EDGAR / OpenCorporates / Wikidata · reverse-WHOIS · crt.sh `?O=` · org-first RIR "dark netblock" recall · ASN hyperscaler-scope guard · discover-only) | org-attack-surface |
| Composite email spoofability verdict (envelope vs header-From · SPF `-all` ≠ spoof-proof · only DMARC governs) + SPF supply-chain (RFC 7208 >10-lookup PermError · dead-include takeover) | email-domain-security |
| FAIR risk quantification (0–100 + A–F score · $-loss IBM/Ponemon per-record bands · board one-pager · ownership/proof demotion cap) | exposure-risk-quantification |
| Continuous exposure monitoring (baseline → re-scan → diff → threshold alert · CTI / ransomware-leak-site chatter · finding-lifecycle FP discipline · durable alert outbox) | continuous-exposure-monitoring |
| Cloud & supply-chain depth (bucket ownership-gated severity · offline AWS account-ID base32 decode · dependency-confusion confirmation · K8s / CI control-plane fingerprint) | cloud-saas-exposure |
| Identity-provider recon (domain→tenant + federation map · pre-auth user-enumeration oracle · name×pattern login synthesis · hard enumeration boundary) | identity-provider-recon |

### Methodology & Reporting

| Capability | Skill |
|---|---|
| 6-stage external recon pipeline + time-budget profiles (1h / 4h / 1d / 1w) | osint-methodology |
| Breach × identity correlation (HudsonRock + HIBP + DeHashed + IntelX) | osint-methodology |
| Findings rubric (CRITICAL/HIGH/MED/LOW/INFO + escalation) | osint-methodology |
| Bug-bounty submission templates (HackerOne / Bugcrowd / Intigriti) | osint-methodology |
| Client deliverable templates (exec summary · risk-translation matrix · cadence) | osint-methodology |
| Reproduction package | osint-methodology |

> Capabilities that lived in the removed `offensive-osint` skill (probe wordlists, secret-regex catalog and `secret_scan.py`, dork corpus, vendor fingerprints, sector notes, `h1_reference.py`, etc.) are available only in the [upstream project](https://github.com/elementalsouls/Claude-OSINT).

---

## Capability Map

Eight skills — the core pair plus six organization-grade depth skills.

```mermaid
%%{init: {'theme':'base', 'themeVariables': {'primaryColor':'#1e293b','primaryTextColor':'#f1f5f9','primaryBorderColor':'#475569','lineColor':'#94a3b8'}}}%%
flowchart LR
    Root(["🦅 claude-osint"])

    Root --> Core["🎯 Core pair"]
    Root --> Depth["🏢 Organization-grade depth"]

    Core --> M["📘 osint-methodology<br/><i>how to think</i>"]
    Core --> J["💼 job-posting-techstack<br/><i>name → careers → ATS → stack</i>"]

    Depth --> O["🏢 org-attack-surface<br/><i>entity → footprint</i>"]
    Depth --> E["✉️ email-domain-security<br/><i>spoofability + SPF chain</i>"]
    Depth --> R["📊 exposure-risk-quantification<br/><i>FAIR $ score</i>"]
    Depth --> CM["🔁 continuous-exposure-monitoring<br/><i>watch + diff + chatter</i>"]
    Depth --> CL["☁️ cloud-saas-exposure<br/><i>cloud + supply-chain</i>"]
    Depth --> ID["🪪 identity-provider-recon<br/><i>tenant + user-enum</i>"]

    M --> M1[Recon Pipeline]
    M --> M2[Asset Graph]
    M --> M3[Findings Rubric]
    M --> M4[Reporting Templates]

    J --> J1[Wikidata domain resolve]
    J --> J2[Careers-page discovery]
    J --> J3[ATS identification]
    J --> J4[Tech-stack profile]
    J --> J5[secure_fetch only]

    style Root fill:#dc2626,stroke:#7f1d1d,color:#fff
    style M fill:#1e293b,stroke:#475569,color:#f1f5f9
    style J fill:#7c2d12,stroke:#9a3412,color:#fef3c7
    style Core fill:#334155,stroke:#475569,color:#f1f5f9
    style Depth fill:#134e4a,stroke:#0f766e,color:#ccfbf1
    style O fill:#042f2e,stroke:#115e59,color:#99f6e4
    style E fill:#042f2e,stroke:#115e59,color:#99f6e4
    style R fill:#042f2e,stroke:#115e59,color:#99f6e4
    style CM fill:#042f2e,stroke:#115e59,color:#99f6e4
    style CL fill:#042f2e,stroke:#115e59,color:#99f6e4
    style ID fill:#042f2e,stroke:#115e59,color:#99f6e4
```

---

## Job-Posting Flow

```mermaid
%%{init: {'theme':'base', 'themeVariables': {'primaryColor':'#1e293b','primaryTextColor':'#f1f5f9','primaryBorderColor':'#475569','lineColor':'#94a3b8'}}}%%
flowchart TD
    A["🎯 Company name<br/><i>authorized target</i>"] --> B["1 · Resolve domain<br/>Wikidata P856 → search → confirm"]
    B --> C["2 · Find careers page<br/>paths · robots/sitemap · prefix sweep · dorks · Wayback"]
    C --> D["3 · Identify ATS<br/>Lever · Greenhouse · Ashby · Workable"]
    D --> E["4 · Pull postings<br/>ATS JSON endpoints, size-limited"]
    E --> F["5 · Extract tech stack<br/>Tech_inferred + confidence"]
    F --> G["📋 Target tech-stack profile"]

    SF[["🔒 every request via<br/>secure_fetch MCP tools"]] -.- B
    SF -.- C
    SF -.- D
    SF -.- E

    style A fill:#3b82f6,color:#fff
    style G fill:#14532d,color:#dcfce7
    style SF fill:#7c2d12,color:#fef3c7
```

For the wider engagement (asset graph, exposure analysis, reporting) see `osint-methodology` and the depth skills.

---

## Usage

### With Claude Code

```bash
# Install all 8 skills (one-time, after clone)
git clone https://github.com/matwilson-panw/Claude-OSINT-Job-Descriptions.git
cd Claude-OSINT-Job-Descriptions
mkdir -p ~/.claude/skills
cp -r skills/* ~/.claude/skills/
ls ~/.claude/skills/
```

Then, in any Claude Code session, ask an OSINT question — the skills auto-load and each triggers on its own relevant phrases (e.g. *"find the careers page for Acme and infer their tech stack"*). Install only the core pair (`osint-methodology` + `job-posting-techstack`) if you want the recon backbone without the org-grade depth skills.

`job-posting-techstack` requires the `secure_fetch` MCP server (`mcp__mcp-gateway__secure_fetch__fetch` / `__search`) to be available in your session.

### With the Claude Skills System

```bash
# Point Claude at a single skill before starting your session
cat skills/job-posting-techstack/SKILL.md | claude --system-file -
```

### Manual (Claude.ai / Claude API)

Paste the contents of any `SKILL.md` into a Project's system prompt or prepend it to your conversation. The files are plain Markdown — also usable as a personal cheat-sheet without Claude.

---

## Authorization

These skills are intended for assets you **own** or have **written authorization to assess** (red-team rules of engagement, bug-bounty in-scope assets, ASM contracts).

All eight skills include a soft scope-check when you ask Claude to act against an unverified third-party target, and the depth skills carry explicit hard-boundary sections (e.g. identity-provider-recon ends at user *enumeration* — never password spray or credential submission).

---

## Documentation

| Doc | Contents |
|---|---|
| [`docs/architecture.md`](docs/architecture.md) | Design philosophy · asset-graph model · confidence/severity/detectability models · diagrams |
| [`docs/coverage.md`](docs/coverage.md) | Coverage breakdown by archetype + engagement phase |
| [`docs/installation.md`](docs/installation.md) | Symlink installs and multi-environment install patterns |
| [`docs/usage.md`](docs/usage.md) | Trigger-phrase reference and prompt templates |
| [`examples/`](examples/) | Job-posting tech-stack walk-through |
| [`tests/smoke-test-prompts.md`](tests/smoke-test-prompts.md) | Self-evaluation prompt suite |
| [`CHANGELOG.md`](CHANGELOG.md) | Version history |
| [`CONTRIBUTING.md`](CONTRIBUTING.md) | Pull-request guidelines |

---

## Sponsors

<p align="center">
  <a href="https://www.apismart.ai/"><picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/sponsors/apismart-dark.png">
    <img alt="ApiSmart" src="assets/sponsors/apismart-light.png" width="210">
  </picture></a>
</p>

**[ApiSmart](https://www.apismart.ai/)** unifies leading LLM, image, and video models through one OpenAI-compatible API. Use one key to switch models, simplify billing, and improve reliability with automatic failover.

<p align="center">
  <a href="https://threatwatch360.com"><picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/sponsors/tw360-dark.svg">
    <img alt="ThreatWatch360" src="assets/sponsors/tw360-light.svg" width="430">
  </picture></a>
</p>

**[ThreatWatch360](https://threatwatch360.com)** is an AI-powered offensive-security platform: continuous Attack Surface Management, AI-assisted penetration testing, brand protection, dark-web monitoring, and Cyber Threat Intelligence in one platform. Validated findings with proof-of-concept and business-impact prioritization — signal over alert fatigue.

---

## About

Operational tradecraft accumulated across external attack-surface engagements, codified into Claude skills. Engagement-platform agnostic - slot into any ASM / ticketing / asset-graph platform you already use, or none.

**Author:** [ElementalSoul](https://github.com/elementalsouls)

**Original framework:** [SnailSploit/offensive-checklist](https://github.com/SnailSploit/offensive-checklist) (v1.x)

**Inspired by:** [Bellingcat's Online Investigations Toolkit](https://www.bellingcat.com/resources/2024/09/24/bellingcat-online-investigations-toolkit/)
· [IntelTechniques](https://inteltechniques.com/tools/)
· [OSINT Framework](https://osintframework.com/)

**Tool inventory:**
. [ProjectDiscovery](https://github.com/projectdiscovery)
· [Six2dez reconftw](https://github.com/six2dez/reconftw)
· [SecLists](https://github.com/danielmiessler/SecLists)
· [Assetnote Wordlists](https://wordlists.assetnote.io/)

## License

This project is dual-licensed:

- **Code** (Python helpers, shell scripts) — [MIT](LICENSE).
- **Content** (skill methodology, wordlists, regex catalogs, severity rubrics, docs) — [Creative Commons Attribution 4.0 International](LICENSE-CONTENT) (CC BY 4.0).

To be precise about the boundary: **`*.py`, `*.sh`, and other source files are MIT; `*.md` documentation, wordlists, regex catalogs, and rubrics are CC BY 4.0.**

Reuse the content freely — including commercially — as long as you credit **Sachin Sharma / Claude-OSINT** and link back to this repository.

---

> *"Give Claude the right skill and it stops being a chatbot. It becomes an operator."*
