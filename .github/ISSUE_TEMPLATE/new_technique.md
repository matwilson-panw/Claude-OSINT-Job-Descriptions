---
name: New technique / ATS source
about: Add a new ATS / job-board source, careers-page discovery step, or tech-stack extraction heuristic
title: '[NEW] '
labels: enhancement, technique
assignees: ''
---

## Type of addition

- [ ] ATS / job-board source (URL pattern + public JSON endpoint) for `job-posting-techstack`
- [ ] Careers-page discovery step (path, subdomain prefix, search dork, domain-resolution heuristic)
- [ ] Tech-stack extraction heuristic (vendor/product → category mapping, codename pattern)
- [ ] Identity-fabric endpoint (target methodology §11)
- [ ] Other: ___________

> Fingerprints, secret patterns, dorks, wordlists and validators belonged to the upstream `offensive-osint` skill, which this fork removed — submit those at <https://github.com/elementalsouls/Claude-OSINT>.

## Concrete addition

Paste the exact content to add. Examples:

**For an ATS source:**

```
| Platform | Board URL | JSON endpoint | Verified via secure_fetch? |
|---|---|---|---|
| <ATS> | `https://jobs.example.com/<slug>` | `https://api.example.com/v1/<slug>/jobs` | yes/no |
```

**For a careers-page discovery step:**

```
https://careers.<domain>/    # prefix: careers
```

## Validation

- [ ] Tested through the `secure_fetch` MCP tools against a real public target — does it actually work?
- [ ] Response size / truncation behavior noted?

## Source / attribution

Where did you find this? (Vendor docs, your own research, etc.)

## Confidence / detectability proposal

What confidence level should findings from this source carry? What's the detectability?

## Self-test prompt

Paste a sample prompt that should now trigger the new content.
