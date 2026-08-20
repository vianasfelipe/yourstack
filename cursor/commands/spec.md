# Spec

Turn vague intent into a Linear-ready spec (ADLC Step 4). Do not skip or
combine phases — the value is in the interrogation, not the template.

## Phase 1 — Understand the why

Before anything else, ask (one question at a time):
- Who is this for and what problem does it solve?
- How does it move the repo's destination (top of `ADLC.md`)?
- What does success look like — observable, not vibes?

Check Linear for an existing issue covering this before drafting a duplicate.

## Phase 2 — Scope and boundaries

- State goal AND non-goals explicitly. Non-goals are where scope creep dies.
- What can go wrong? (failure modes, abuse, edge cases)
- What is the smallest version that still moves the destination?

## Phase 3 — Technical interrogation (read code first)

Hard requirement: **read the relevant code before writing the spec.** Then:
- List the file paths the change will touch.
- Note constraints from the project's rules (`.cursor/rules/`) and `AGENTS.md`
  — approved deps, module boundaries, frozen decisions.
- Identify the risk tier: T1 (docs/tests), T2 (product code), T3 (paths listed
  in ADLC.md as T3). When in doubt, tier up.
- Decide: agent-safe (scoped, offline-testable) or needs IDE / human label?

## Phase 4 — Draft and review

Draft the spec with exactly these sections:

```
## Goal
## Non-goals
## Acceptance criteria   (testable, numbered)
## Relevant paths
## Test plan             (commands to run; manual steps if unavoidable)
## Risk tier + sign-off needed
## Agent-safe?           (yes/no + why)
```

Then challenge the plan like a reviewer would (scope first):
- Could half of this ship first and teach us something? Offer the cut
  (see `.cursor/principles/smallest-change.md`).
- What input, state, or sequence breaks the approach?
- Can CI prove it works, or does verification depend on a human with
  credentials? If human-only, label it.

Quality gate before filing — reject your own draft if:
- An implementor could not build this without guessing
- Acceptance criteria are not mechanically checkable
- The test plan says "test manually" for something CI could cover
- Secrets, tokens, or customer data appear anywhere in the text

## Phase 5 — File it

Create the Linear issue (or output the issue body for the user to file).
Title: why-focused, not how-focused. Stop after filing — building starts only
after the tier's sign-off per ADLC.md.
