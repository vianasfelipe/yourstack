# Playbook: bug-fix

Reproduce a defect, root-cause it, fix with evidence.

1. **Reproduce first.** A failing test, script, or exact manual steps that
   show the bug. No repro → investigate until you have one, or downgrade the
   work to "mitigation" and say so (see `principles/root-causes.md`).
2. **Root-cause before touching code.** State the mechanism in one sentence:
   "X happens because Y does Z when W." If you can't, keep digging.
3. **Fix at the cause**, not where the symptom surfaced.
4. **The repro becomes the regression test.** It must fail before the fix and
   pass after — show both runs (see `principles/prove-it-works.md`).
5. **Check the blast radius.** What else calls this path? Run the mandatory
   suite plus anything covering the neighbors.
