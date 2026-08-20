# Review

Pre-push safety and correctness review, judged against THIS repo's safety
bars. Generic ritual, local judgment.

1. Read `.cursor/BUGBOT.md` (or `BUGBOT.md` at the repo root). That file is
   the checklist — this command has no hardcoded rules. If it doesn't exist,
   stop and tell the user to create it from the stack's template.
2. Diff the branch against the default base (or uncommitted changes if no
   branch work).
3. Walk every "always flag" item in BUGBOT.md against the diff. For each hit,
   verify against the actual code — no findings from pattern-matching alone.
4. Also flag, regardless of BUGBOT.md:
   - Secrets, tokens, or customer data in the diff
   - New dependencies not justified in the PR/spec
   - Tests deleted or weakened without explanation
   - Violations of `.cursor/principles/` — especially fail-closed (invented
     fallbacks) and prove-it-works (claims without evidence)
5. Ignore pure style nits unless they hide a bug.
6. Output: **P0 / P1 / P2 findings with file:line references** and the
   smallest fix for each. If clean, say "no P0/P1 findings" in one line and
   stop — do not pad the report.
