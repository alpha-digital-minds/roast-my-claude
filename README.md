<div align="center">

# 🔥 roast-my-claude

**Make Claude roast its own output — then rewrite it properly.**

*A Claude Code skill that trades polite self-review for specific, reasoned self-criticism, and forces a rewrite that addresses every point.*

[![Claude Code Skill](https://img.shields.io/badge/Claude%20Code-skill-D97757?logo=anthropic&logoColor=white)](https://docs.anthropic.com/en/docs/claude-code)
[![Install](https://img.shields.io/badge/install-one--liner-00A67E?logo=gnubash&logoColor=white)](#-install)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen)](https://github.com/alpha-digital-minds/roast-my-claude/pulls)
[![Stars](https://img.shields.io/github/stars/alpha-digital-minds/roast-my-claude?style=social)](https://github.com/alpha-digital-minds/roast-my-claude/stargazers)

</div>

---

## 🧠 Why

Ask an LLM to "review your work" and it will pat you on the head. Ask it to roast its work with specific, reasoned criticism, and something different happens — it has to name a concrete flaw, justify *why* it's wrong, and then rewrite the part it just took apart. The bite is the feature. The rewrite is the payoff.

## 🎬 What it looks like

<details open>
<summary><strong>Example: after Claude writes a shaky Python function</strong></summary>

> **You:** `/roast`
>
> **Claude:**
>
> ## 🔥 Roast
>
> 1. You wrapped the entire function in one `try/except Exception` and logged `"something went wrong"`. That is not error handling, that is a cope. You have no idea which call failed, the caller has no idea what to retry, and the log line is indistinguishable from the other 400 copies of it.
> 2. The retry loop has no backoff and no cap. On a transient 503 you will hammer the upstream service until something else — a rate limiter, a pager, an angry SRE — stops you.
> 3. You parsed the response with `json.loads(resp.text)` and never checked the status code. A 500 with an HTML error page is going to raise `JSONDecodeError` and get swallowed by the `except` above. The symptom will be silence.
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
> - Roast #2 → added exponential backoff with jitter, capped at 5 attempts.
> - Roast #3 → `resp.raise_for_status()` before parsing; explicit content-type check.

</details>

---

## 🚀 Install

### One-liner (recommended)

User-level — available in every project:

```sh
curl -fsSL https://raw.githubusercontent.com/alpha-digital-minds/roast-my-claude/main/install.sh | bash
```

Project-level — scoped to the current repo:

```sh
curl -fsSL https://raw.githubusercontent.com/alpha-digital-minds/roast-my-claude/main/install.sh | bash -s project
```

### Read-before-bash

If piping a script to bash makes you itch (it should):

```sh
curl -fsSL https://raw.githubusercontent.com/alpha-digital-minds/roast-my-claude/main/install.sh -o install.sh
less install.sh
bash install.sh              # or: bash install.sh project
```

### Manual

<details>
<summary>Drop <code>SKILL.md</code> into your skills directory yourself</summary>

```sh
# User-level — available in every project
mkdir -p ~/.claude/skills/roast
curl -fsSL https://raw.githubusercontent.com/alpha-digital-minds/roast-my-claude/main/SKILL.md \
  -o ~/.claude/skills/roast/SKILL.md

# Project-level — scoped to the current repo
mkdir -p .claude/skills/roast
curl -fsSL https://raw.githubusercontent.com/alpha-digital-minds/roast-my-claude/main/SKILL.md \
  -o .claude/skills/roast/SKILL.md
```

Or, if you cloned the repo:

```sh
cp SKILL.md ~/.claude/skills/roast/SKILL.md
```

</details>

Restart Claude Code after install. You should see `/roast` in the slash-command list.

---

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

## 🧩 How it works

| Step | What happens |
| ---- | ------------ |
| **1. Target** | Identifies the last substantive thing Claude produced (code, plan, explanation). |
| **2. Roast** | 3–5 specific criticisms — each names a concrete flaw *and* explains why it's actually wrong. |
| **3. Lesson** | Distills the underlying principles the roast exposed. |
| **4. Rewrite** | Produces a corrected version that addresses every point, not a surface patch. |
| **5. Audit** | Maps each roast point to its specific fix. If a criticism can't point to a change, the criticism was theater. |

If the prior output was genuinely solid, the skill will say so and refuse to manufacture flaws. Forced roasts on good work produce worse work.

## 🚫 What it won't do

- **Roast the user.** The request was fine; the execution was not.
- **Grovel or apologize.** The roast is a tool, not a therapy session.
- **Nitpick style** (naming, comment density) unless it causes real problems.
- **Invent a target** when there's no prior output to critique.

## 🤝 Contributing

Issues and PRs welcome — especially:

- Roast examples worth showcasing (sanitized).
- Tone tweaks that sharpen the critique without turning it mean.
- Edge cases where the skill over- or under-fires.

Before filing, skim [`SKILL.md`](./SKILL.md) — the design intent is tight and most changes land best as small, surgical edits.

## ⭐ Leave a star

If `/roast` caught a flaw your next prompt would've missed, [**drop a star on GitHub**](https://github.com/alpha-digital-minds/roast-my-claude). One click, helps other people find the skill, costs you nothing.

## 📜 License

[MIT](./LICENSE) © Alpha Digital Minds

<div align="center">

*Built for [Claude Code](https://docs.anthropic.com/en/docs/claude-code). Roasting Claude, so you don't have to.*

</div>
