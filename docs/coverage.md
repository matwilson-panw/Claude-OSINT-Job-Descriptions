# Coverage Analysis

Honest assessment of what these skills cover vs. what real practitioners need.

> **Fork notice.** This fork removed the `offensive-osint` skill (the ~4,700-line technique / wordlist / regex arsenal; upstream: [elementalsouls/Claude-OSINT](https://github.com/elementalsouls/Claude-OSINT) v2.2) and extracted its job-posting capability into the standalone [`job-posting-techstack`](../skills/job-posting-techstack/) skill. **Every percentage on this page was estimated upstream for the full library including `offensive-osint` and has not been re-estimated for this fork.** They overstate what the fork covers — particularly active recon, secret hunting, web/cloud probing and vendor fingerprinting. They are kept for reference and labelled "upstream estimate".

## Headline number

**Not re-estimated for this fork.** Upstream's estimate for the full v2.x library was:

- **~85–90%** of what an experienced practitioner would reach for during the **OSINT/recon phase** of an authorized external red-team engagement.
- **~35–45%** of what a full external red-team operator does in their job (most red-team work is exploitation + post-exploit, intentionally out of scope).

What this fork actually contains: the `osint-methodology` framework, the six depth skills, and one focused recon capability — company name → careers page → ATS → tech-stack profile (`job-posting-techstack`, all lookups via the `secure_fetch` MCP tools).

## What the org-grade depth skills add

The six depth skills extend the core pair (`osint-methodology` + `job-posting-techstack`) past single-target discovery into enterprise attack-surface reasoning — the areas earlier versions were thinnest on:

- **`org-attack-surface`** — legal-entity → owned-footprint attribution (subsidiaries, dark netblocks, ASN scope). Closes the "whose assets are these, really?" gap the core pair leaves to the operator.
- **`email-domain-security`** — a defensible spoofability *verdict* (not just a record dump) + SPF supply-chain analysis.
- **`exposure-risk-quantification`** — turns findings into a 0–100 + A–F score and a $-denominated board deliverable. Lifts the Reporting phase.
- **`continuous-exposure-monitoring`** — re-scan/diff + CTI chatter + FP discipline. Lifts the previously-thin Re-test / continuous-monitoring phase.
- **`cloud-saas-exposure`** — ownership-gated bucket triage, offline AWS account-ID decode, dependency-confusion confirmation.
- **`identity-provider-recon`** — tenant/federation mapping + a disciplined pre-auth user-enumeration oracle with a hard boundary.

All six stay strictly passive/read-only; each carries an explicit boundary that stops it short of active exploitation.

## By practitioner archetype

Percentages are **upstream estimates for the full library (including the removed `offensive-osint`); not re-estimated for this fork.**

| Archetype | Upstream estimate | Why |
|---|---|---|
| **Pure OSINT analyst** | **~90%** | Skills are built for this. |
| **External attack-surface analyst (CyCognito-style)** | **~90%** | Direct overlap with the methodology; the org-grade skills add entity→footprint attribution, $-denominated risk scoring, and continuous re-scan/diff — the CyCognito-class core. |
| **Bug bounty hunter** | **~75–80%** | Strong on recon; thin on exploit techniques. |
| **Threat intel investigator** | **~75%** | RU/CN pivots, attribution discipline, malware basics, plus infrastructure-tracking-over-time and adversary-chatter/ransomware-leak monitoring (continuous-exposure-monitoring). |
| **External red teamer (recon phase)** | **~85–90%** | The OSINT phase is well-covered. |
| **External red teamer (full engagement)** | **~35–45%** | Recon is ~30–40% of a full engagement; rest (exploitation, post-exploit, lateral, reporting) is mostly out of scope. |
| **Internal red teamer (assumed-breach)** | **~10%** | Almost entirely out of scope. |
| **Adversary emulation / TTP-driven** | **~25%** | Threat-actor section exists; specific TTP playbooks per APT don't. |
| **Physical pentester** | **~25%** | Sat imagery + LinkedIn intel cover scouting; physical execution doesn't. |
| **Social engineer** | **~50%** | Pretext development covered; payload crafting + voice tradecraft not. |
| **Purple teamer** | **~30%** | No SOC-coordination guidance. |

## By engagement phase

Percentages are **upstream estimates for the full library (including the removed `offensive-osint`); not re-estimated for this fork.** Phases that leaned on the arsenal (external OSINT / active recon in particular) are the most overstated.

| Phase | Upstream estimate |
|---|---|
| Pre-engagement (RoE, scoping, NDAs, SOW, pricing) | ~10% |
| **External OSINT / passive recon** | **~85–90%** |
| **External active recon (light probing)** | **~75–85%** |
| Phishing payload crafting + delivery | 0% (out of scope) |
| Initial access (exploit execution) | ~5% (we identify, don't exploit) |
| Foothold / persistence | 0% (out of scope) |
| Privilege escalation (local + AD) | 0% (out of scope) |
| Lateral movement | 0% (out of scope) |
| C2 infrastructure | 0% (out of scope) |
| AV/EDR evasion | 0% (out of scope) |
| Domain dominance | 0% (out of scope) |
| Data exfiltration tradecraft | 0% (out of scope) |
| Cleanup / artifact removal | 0% (out of scope) |
| **Reporting (technical + exec + board $)** | **~85%** |
| Disclosure / vendor coordination | ~60% |
| **Re-test / continuous monitoring** | **~75%** (continuous-exposure-monitoring: re-scan/diff loop + CTI chatter + FP discipline + alert outbox) |
| Purple-team / SOC-coordination | 0% |
| Lessons-learned / engagement retrospective | ~20% |

## What's deliberately out of scope (and why)

- **Active exploitation, post-exploitation, malware** — operational tradecraft, different domain, safety posture concerns.
- **C2 frameworks, AV/EDR evasion** — operational tradecraft, large body of separate knowledge.
- **AD attacks, BloodHound, Kerberos** — internal recon, not external.
- **Specific client-portal report formats** — too company-specific to template usefully.
- **Pricing, NDA, SOW templates** — business operations, not technical.
- **Real PII / breach corpus content** — privacy + opsec.

## Smoke-test results (44 prompts)

The repo ships 44 self-test prompts ([`tests/smoke-test-prompts.md`](../tests/smoke-test-prompts.md)): methodology core (1–9), `job-posting-techstack` including `secure_fetch` enforcement (10–20), the six org-grade depth skills (21–36), and scope-check / hard-boundary refusal tests (B1–B8). The suite was rewritten for this fork after `offensive-osint` was removed.

| Run | PASS | PARTIAL | FAIL | Grade |
|---|---|---|---|---|
| Upstream v2.0 (initial) | 1 | 9 | 22 | C |
| Upstream v2.1 (32 prompts) | 31 | 1 | 0 | A |
| Upstream v2.3 / org-grade (56 prompts, full library incl. `offensive-osint`) | 56 | 0 | 0 | A+ |
| **current (44 prompts, 8 skills)** | — | — | — | **not yet run** |

The three upstream rows were measured on a different skill set and do not carry over; the fork's 44-prompt suite has not been run yet.

## Caveats

Any self-test number here is **Claude grading itself on tests Claude designed** (the upstream 100% PASS was exactly that). It's a useful signal for tracking gaps but not an objective measure of real-world coverage. A real practitioner would find more gaps. When the 44-prompt suite is run, treat the result as "the skills answer the obvious questions"; non-obvious questions may need a follow-on iteration.

## What experienced practitioners would say is still missing (within OSINT scope)

If a senior offensive consultant reviewed the upstream v2.1 library and stayed within OSINT scope, here's what they'd flag as still missing (this fork additionally lacks everything that lived in `offensive-osint` — see the fork notice above):

1. **Specific tool-chaining recipes** — "use spiderfoot → export CSV → maltego transforms → asset graph" workflows. We name tools; we don't compose them step-by-step.
2. **Recon-ng / SpiderFoot / Maltego module-by-module configuration** — these are full ecosystems; we treat them as pointers.
3. **Custom Burp Suite / OWASP ZAP setup for engagements** — the "configure your active proxy for an engagement" guide.
4. **OPSEC infrastructure as code** — Terraform/Ansible to spin up clean engagement infrastructure (proxy stacks, redirectors).
5. **Sector-specific deep dives** — `offensive-osint` §47 (upstream, removed in this fork) was a starting point, not a deep dive (real healthcare RT specialists know HL7 trafficking like a second language).
6. **Adversary-emulation playbooks per APT** — "to simulate APT29's external recon, use these specific tools/techniques."
7. ~~**Continuous-monitoring orchestration** — daily diff scripts, alert pipelines, false-positive tuning.~~ **Shipped** in the `continuous-exposure-monitoring` skill (baseline→re-scan→diff→threshold-alert loop, CTI chatter, finding-lifecycle FP discipline, durable alert outbox).
8. **Multi-tenant engagement workflow** — how an MSSP runs 30 concurrent ASM engagements without crossing wires.
9. **Client-specific report styling** — every Big-4 consultancy has their own template.
10. **Tool failure recovery** — when Shodan rate-limits during a critical phase, what's plan B/C/D?

Upstream estimated these would push coverage to ~95% of OSINT-phase work. Each would add 200–500 lines and approach the limits of what a single skill can usefully encode.

## Roadmap

| Phase | Status | Description |
|---|---|---|
| v1.0 | ✅ Done | Original framework |
| v2.0 | ✅ Done | External-red-team posture rewrite |
| v2.1 | ✅ Done (upstream) | Comprehensive expansion of the methodology + `offensive-osint` pair |
| Org-grade depth | ✅ Done (upstream) | Six skills — org-attack-surface, email-domain-security, exposure-risk-quantification, continuous-exposure-monitoring, cloud-saas-exposure, identity-provider-recon; `osint-methodology` v2.3 (6-stage pipeline) |
| **Fork: job-posting-techstack** | ✅ **Current** | `offensive-osint` removed; its job-posting capability extracted into `job-posting-techstack` v1.0 with careers-page discovery (Wikidata → careers paths / prefix sweep → ATS identification → ATS JSON endpoints) and mandatory `secure_fetch` lookups. 44-prompt smoke suite written, not yet run |
| Next | 🔜 | Multi-tenant / MSSP engagement workflow · Burp extension recipes · adversary-emulation playbooks per APT |
| v3.0 | 🔜 | Plugin manifest for one-click Claude Code install + optional MCP server companion |

## Bottom line

Upstream estimated the full library (with `offensive-osint`) at **~85–90%** of OSINT-phase work and **~35–45%** of a full red-team operator's job; the gap to the latter is mostly intentional (out of scope). **This fork has not been re-estimated** and covers materially less recon technique: it keeps the methodology framework, the six depth skills and the job-posting / careers-page capability, but not the removed technique arsenal.

The skills are not a replacement for a senior red teamer on a full engagement.
