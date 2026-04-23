# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

A single Claude Code skill: `SKILL.md` defines the `/roast` skill, which directs Claude to self-critique its most recent output with specific, biting criticism and then produce a rewritten version that addresses each point.

There is no source code, build system, test suite, or package manifest — edits to this repo are almost always edits to `SKILL.md` itself.

## Design intent (read before editing SKILL.md)

The skill's value comes from a small set of deliberate constraints. Preserve them:

- **Specificity is the whole mechanism.** Vague roasts ("this could be better") produce vague rewrites. Every roast bullet must name a concrete flaw *and* explain why it's wrong — the reasoning is what forces the improved version.
- **Roast the work, never the user or the model-as-being.** No groveling, no fake humility, no cruelty about the user. The tone is dry/sarcastic/exasperated, applied to the output.
- **Refusal-on-good-work is a feature, not an escape hatch.** If prior output is solid, the skill must say so rather than manufacture flaws. Forced roasts on good work degrade it.
- **Every roast point must map to a fix.** The final "Changes made" list is the honesty check — if a criticism can't point to a concrete change in the rewrite, the criticism was theater.
- **Skip superficial style nits** (naming, comments) unless they cause real problems. Target correctness, design, completeness, reasoning.

When changing the output format or procedure, check that these properties still hold end-to-end.

## Frontmatter

The YAML frontmatter (`name`, `description`, `argument-hint`) is consumed by the Claude Code skill system. The `description` is what Claude uses to decide when to invoke the skill, so changes there directly affect trigger behavior — edit with that in mind.
