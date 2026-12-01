# Usage

## Quick reference

| Goal | What to type | Skill |
|---|---|---|
| Plan an engagement | "Plan a 1-day external recon on acme.com (in-scope BB)" | osint-methodology |
| Find a careers page | "Find the careers page and ATS board for Acme Industries" | job-posting-techstack |
| Infer a tech stack | "Infer Acme's internal tech stack from its job postings" | job-posting-techstack |
| Map an org's footprint | "Map the owned external footprint of 'Acme Industries Ltd', starting from the legal entity" | org-attack-surface |
| Write a client report | "Write the executive summary for an engagement that found 2 CRIT, 5 HIGH, 12 MED" | osint-methodology §16 |
| Submit a bounty report | "Format my finding as a HackerOne report: unauth POST /api/users on api.example.com" | osint-methodology §15 |

## Job-posting workflow

```
You: Find Acme Industries' careers page and tell me what tech they run.

Claude: [job-posting-techstack — every lookup goes through the secure_fetch MCP
         tools (no curl/dig/WebFetch):
         1. Resolve the domain: Wikidata SPARQL (P856) → search fallback → confirm homepage
         2. Find the careers page: /careers, /jobs, robots.txt + sitemap →
            careers./jobs. prefix sweep → search dorks → Wayback CDX
         3. Identify the ATS (Greenhouse / Lever / Ashby / Workable) from apply links
         4. Pull postings from the ATS JSON endpoint (asks before raising size limits)
         5. Emit Tech_inferred entries (TENTATIVE) + a tech-stack profile]
```

## Scope check

For an unverified third-party target, the skills ask whether you own it or have written authorization. State authorization upfront to skip the question:

```
You: I'm doing in-scope external recon on chase.com (authorized red-team
     engagement, ROE allows passive enumeration). Where do I start?
```

## Tips

- Ask Claude to **show which sections it's using** so you can verify and learn the structure.
- Treat engagements as a growing asset graph; periodically ask for the highest-ROI next step.
- Keep **confidence levels** honest: TENTATIVE stays TENTATIVE until upgraded per `osint-methodology` §2.1.

## Anti-patterns

- ❌ Pasting real PII, credentials or breach data into the prompt.
- ❌ Skipping the scope check on an engagement that isn't authorized.
- ❌ Treating output as ground truth without verifying against your own context.
- ❌ Having `job-posting-techstack` use `curl`, `dig`, `WebFetch` or `WebSearch` — it must use `secure_fetch`.

See [`../examples/`](../examples/) for the end-to-end job-posting walkthrough.
