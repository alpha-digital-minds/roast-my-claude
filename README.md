<div align="center">

# 🔥 roast-my-claude

**Make Claude roast its own output — then rewrite it properly.**

[![Claude Code Skill](https://img.shields.io/badge/Claude%20Code-skill-D97757?logo=anthropic&logoColor=white)](https://docs.anthropic.com/en/docs/claude-code)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
[![Stars](https://img.shields.io/github/stars/alpha-digital-minds/roast-my-claude?style=social)](https://github.com/alpha-digital-minds/roast-my-claude/stargazers)

</div>

---

`/roast` is a one-file Claude Code skill. It forces Claude to name concrete flaws in its last output — with reasoning, not vibes — then rewrite the work so every flaw is actually fixed. The bite is the feature; the rewrite is the payoff.

## 🎬 What a roast looks like

The snippet below is **illustrative**, not a real session transcript — but it's the shape of what you get.

> **You:** `/roast`
>
> **Claude:**
>
> ## 🔥 Roast
>
> 1. You wrapped the entire function in one `try/except Exception` and logged `"something went wrong"`. That is not error handling, that is a cope. You have no idea which call failed, the caller has no idea what to retry, and the log line is indistinguishable from the other 400 copies of it.
> 2. The retry loop has no backoff and no cap. On a transient 503 you'll hammer the upstream until a rate limiter, a pager, or an angry SRE stops you.
> 3. You parsed with `json.loads(resp.text)` and never checked the status code. A 500 with an HTML body raises `JSONDecodeError`, which the blanket `except` swallows. The symptom is silence.
>
> ## What this actually means
>
> - Broad `except` clauses are load-bearing only for the person writing them.
> - Retries without backoff are a distributed-denial-of-self attack.
> - Parse after you verify the response shape, not before.
>
> ## Corrected version
>
> *[full rewritten function]*
>
> ## Changes made
>
> - Roast #1 → narrowed exceptions to `httpx.HTTPError` and `json.JSONDecodeError`, each with a distinct log line and re-raise.
> - Roast #2 → exponential backoff with jitter, capped at 5 attempts.
> - Roast #3 → `resp.raise_for_status()` before parsing; explicit content-type check.

## 🚀 Install

**Recommended — git clone.** One command, and `git pull` keeps you current.

```sh
# User-level (available in every project)
git clone https://github.com/alpha-digital-minds/roast-my-claude.git ~/.claude/skills/roast
```

Scoped to a single repo:

```sh
git clone https://github.com/alpha-digital-minds/roast-my-claude.git .claude/skills/roast
```

<details>
<summary><strong>No git? Alternative install paths</strong></summary>

**Just the skill file, via curl:**

```sh
mkdir -p ~/.claude/skills/roast
curl -fsSL https://raw.githubusercontent.com/alpha-digital-minds/roast-my-claude/main/SKILL.md \
  -o ~/.claude/skills/roast/SKILL.md
```

**Install script** (supports a `project` argument for repo-scoped installs):

```sh
curl -fsSL https://raw.githubusercontent.com/alpha-digital-minds/roast-my-claude/main/install.sh | bash
```

Inspect before running if you'd rather not pipe to bash:

```sh
curl -fsSL https://raw.githubusercontent.com/alpha-digital-minds/roast-my-claude/main/install.sh -o install.sh
less install.sh && bash install.sh
```

</details>

Restart Claude Code after install. `/roast` will appear in the slash-command list.

## 🎯 Use

Point it at your last output:

```
/roast
```

Or aim it at something specific:

```
/roast the architecture
/roast that regex
/roast the error handling
```

If the prior output was genuinely solid, the skill will say so and refuse to manufacture flaws — see [`SKILL.md`](./SKILL.md) for the full procedure.

## 🚫 What it won't do

- **Roast the user.** The request was fine; the execution was not.
- **Grovel or apologize.** The roast is a tool, not a therapy session.
- **Nitpick style** (naming, comment density) unless it causes real problems.
- **Invent a target** when there's no prior output to critique.

## 🤝 Contributing

Issues and PRs welcome — especially:

- Real roast examples worth showcasing (sanitized).
- Tone tweaks that sharpen the critique without turning it mean.
- Edge cases where the skill over- or under-fires.

Skim [`SKILL.md`](./SKILL.md) before filing — the design intent is tight, and most changes land best as small, surgical edits.

## ⭐ Leave a star

If `/roast` caught a flaw your next prompt would've missed, [**drop a star on GitHub**](https://github.com/alpha-digital-minds/roast-my-claude). One click, helps other people find the skill, costs you nothing.

## 📜 License

[MIT](./LICENSE) © [Alpha Digital Minds](https://www.adminds.at)

<div align="center">

*Built for [Claude Code](https://docs.anthropic.com/en/docs/claude-code). Roasting Claude, so you don't have to.*

</div>
