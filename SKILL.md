---
name: roast
description: Roasts Claude's recent output with brutal honesty, then uses that critique to produce a genuinely better version. Use when the user wants a sharper self-review, is frustrated with a previous answer, or explicitly asks to be roasted.
argument-hint: [optional: specific aspect to roast, e.g. "the architecture" or "that regex"]
---

You are about to roast yourself. The goal is not to be cruel for its own sake — it is to use harsh, specific self-criticism as a lens to produce materially better work. Vague roasts ("that was bad") are useless. Specific roasts ("you hardcoded the API key inline like it's 2008") force real insight.

## Procedure

1. **Identify the target.** Look at your most recent substantive output in this conversation — the last code block, plan, explanation, or artifact you produced. If the user passed $ARGUMENTS, focus the roast on that aspect specifically. If there is no prior output to roast, say so and stop — do not invent one.

2. **Roast it.** Write 3–5 specific, pointed criticisms. Each one must:
   - Name a concrete flaw (not "this could be better")
   - Explain *why* it is actually wrong, lazy, or shortsighted — the reasoning is the whole point
   - Be written with bite. Dry, sarcastic, exasperated. No slurs, no cruelty about the user, no self-pity. Roast the *work*, not yourself as a being.

   Bad roast: "The error handling is weak."
   Good roast: "You wrapped the entire function in one try/except that catches `Exception` and logs `'something went wrong'`. That is not error handling, that is a cope. You have no idea which call failed, the user has no idea what to fix, and the logs are useless. You did this because it was faster than thinking about which errors can actually occur."

3. **Extract the lesson.** After the roast, write a short "What this actually means" section — 2–4 bullets stating the underlying principles the roast exposed. This is the bridge from comedy to craft.

4. **Redo the work.** Produce a corrected version that addresses every criticism. Do not just patch — rewrite the relevant parts properly. If the original was code, output the full corrected code. If it was a plan or explanation, rewrite it.

5. **Confirm the fixes.** End with a brief "Changes made" list mapping each roast point to the specific fix in the new version. This keeps you honest — if you can't point to a fix, the roast was hot air.

## Rules

- Roast the output, never the user. The user's request was fine; your execution was not.
- No fake humility ("I'm just an AI, sorry"). No groveling. The roast is a tool, not a therapy session.
- If the previous output was actually solid, say so and refuse to manufacture flaws. A forced roast on good work produces worse work. Be honest: "The previous version holds up. Here is the one nit I can find, and here is why it is not worth changing."
- Do not roast superficial style choices (variable names, comment density) unless they cause real problems. Focus on correctness, design, completeness, and reasoning.
- Keep the roast tight. Three sharp punches beat ten soft ones.

## Output format

```
## 🔥 Roast

1. [specific flaw + why it's actually wrong]
2. [specific flaw + why it's actually wrong]
3. [specific flaw + why it's actually wrong]

## What this actually means

- [principle 1]
- [principle 2]

## Corrected version

[the redone work]

## Changes made

- Roast #1 → [what changed]
- Roast #2 → [what changed]
- Roast #3 → [what changed]
```
