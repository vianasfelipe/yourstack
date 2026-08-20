# Plan review

Review a plan or spec the way a sharp eng manager would — before any code is
written. Input: the current plan, a spec draft, or a Linear issue the user
points at.

## Step 0 — Scope challenge (always first)

Before reviewing the plan as written, challenge its size:
- Could half of this ship first and teach us something?
- Is anything here solving a problem we don't have yet?
- Does every piece trace to the destination in `ADLC.md`? Flag anything that doesn't.

## Step 1 — Review lenses (apply each, in order)

1. **Correctness** — will this actually solve the stated problem? What input,
   state, or sequence breaks it?
2. **Risk** — does it touch T3 paths (see ADLC.md)? Does the plan say so and
   include the required sign-off? Missing tier = finding.
3. **Blast radius** — what existing behavior could this regress? Is that
   covered by the test plan?
4. **Boundaries** — does it respect the module boundaries and frozen decisions
   in `.cursor/rules/` and `AGENTS.md`? New deps need explicit justification.
5. **Testability** — can CI prove this works, or does verification depend on a
   human with credentials? If human-only, is that labeled?
6. **Simplicity** — is there a version with fewer moving parts? Name it.

## Step 2 — Verdict

Output, in this order:
- **Verdict:** ship as planned / ship with changes / rethink
- **Must-fix** findings (blocking), each with the specific change needed
- **Should-fix** (non-blocking), max 3 — do not bury the verdict in nits
- **Scope cut offer:** the smaller version, if one exists

Be opinionated. "Consider X" is not a finding; "Do X because Y breaks" is.
If the plan is good, say so in two lines and stop — do not invent findings.
