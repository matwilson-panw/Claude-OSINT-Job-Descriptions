# Coverage

## What this fork contains

- **`osint-methodology`** — recon framework: pipeline, asset graph, confidence/severity rubrics, reporting templates.
- **`job-posting-techstack`** — company name → domain (Wikidata) → careers page → ATS (Lever · Greenhouse · AshbyHQ · Workable) → tech-stack profile. All lookups via `secure_fetch`.
- **`org-attack-surface`** — legal entity → owned domains, netblocks and ASNs. Discover-only.

> **Fork note.** The upstream project ([elementalsouls/Claude-OSINT](https://github.com/elementalsouls/Claude-OSINT)) covers far more (probe wordlists, secret catalog, vendor fingerprints, email security, risk scoring, monitoring, and more). Its coverage estimates were measured on that full library and **do not apply here**; this fork has not been re-estimated.

## Not covered

- Active exploitation, post-exploitation, malware, C2, AV/EDR evasion.
- Active Directory / internal recon.
- Pricing, NDA and SOW templates; client-specific report formats.
- Real PII or breach-corpus content.
- Anything that lived only in the removed upstream skills.

## Known gaps in the job-posting skill

- **Workable** has no verified JSON endpoint; the skill falls back to the HTML board.
- Greenhouse and Ashby feeds can be very large; the skill relies on truncation and asks before raising limits.
- LinkedIn, Indeed and Glassdoor are listed as sources but are not scripted.

## Testing

[`tests/smoke-test-prompts.md`](../tests/smoke-test-prompts.md) has 27 prompts. **Not yet run.** Any score would be Claude grading prompts Claude wrote, so treat it as a gap-finding aid, not an objective measure.
