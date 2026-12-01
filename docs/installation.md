# Installation

Skills are plain Markdown. Claude Code reads them from `~/.claude/skills/`.

## Claude Code

```bash
git clone https://github.com/matwilson-panw/Claude-OSINT-Job-Descriptions.git
cd Claude-OSINT-Job-Descriptions
mkdir -p ~/.claude/skills
cp -r skills/* ~/.claude/skills/
```

Or symlink so `git pull` keeps you current:

```bash
git clone https://github.com/matwilson-panw/Claude-OSINT-Job-Descriptions.git ~/.local/share/Claude-OSINT-Job-Descriptions
mkdir -p ~/.claude/skills
for s in ~/.local/share/Claude-OSINT-Job-Descriptions/skills/*/; do
  ln -sf "$s" ~/.claude/skills/"$(basename "$s")"
done
```

For the minimum, copy only `skills/job-posting-techstack`.

**Verify:** in a new session, ask *"Find the careers page for Stripe and tell me what tech stack they use."* Claude should trigger `job-posting-techstack` and run its lookups through the `secure_fetch` MCP tools.

## `job-posting-techstack` requires `secure_fetch`

Every web lookup the skill makes uses `mcp__mcp-gateway__secure_fetch__fetch` and `mcp__mcp-gateway__secure_fetch__search`. Make sure your MCP gateway exposes them before using the skill; without them it should stop and say so rather than fall back to `curl`, `dig`, `WebFetch` or `WebSearch`.

## Claude.ai

Create a Project → **Add knowledge** → upload the `SKILL.md` of each skill you want. (The `secure_fetch` tools are only available where your MCP gateway is connected.)

## Claude API

Concatenate the `SKILL.md` files into the system prompt:

```python
from anthropic import Anthropic

client = Anthropic()
skills = {n: open(f"skills/{n}/SKILL.md").read()
          for n in ("osint-methodology", "job-posting-techstack")}
system = "You are an OSINT recon assistant for authorized engagements.\n\n" + "\n\n".join(
    f"=== SKILL: {n} ===\n{t}" for n, t in skills.items())

resp = client.messages.create(
    model="claude-sonnet-5-5", max_tokens=4096, system=system,
    messages=[{"role": "user", "content": "Plan a 4-hour external recon on acme.com (in-scope BB)"}],
)
print(resp.content[0].text)
```

## Troubleshooting

- **Skill not recognized:** the file must be `~/.claude/skills/<skill-name>/SKILL.md`; restart Claude Code; check the YAML frontmatter starts and ends with `---`.
- **Skill doesn't trigger:** rephrase using a phrase from its `triggers:` list, or [open an issue](https://github.com/matwilson-panw/Claude-OSINT-Job-Descriptions/issues) to add yours.
- **Version check:** `grep "^version:" skills/*/SKILL.md`.

## Uninstall

```bash
rm -rf ~/.claude/skills/{osint-methodology,job-posting-techstack,org-attack-surface}
```
