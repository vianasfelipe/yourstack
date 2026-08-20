# PR ready

Prepare a merge-ready summary for the current branch (ADLC Step 7 entry).

1. Run `git status`, `git diff <base>...HEAD`, and `git log <base>..HEAD`
   (base = `main` unless the repo says otherwise).
2. Run the mandatory tests listed in `AGENTS.md` if behavior changed. Paste
   real output — a PR without proof is not ready.
3. Draft:
   - **PR title** — why-focused
   - **Summary** — 1–3 bullets
   - **Test plan** — checklist of what was run, plus what could NOT be
     verified and why (be honest; the reviewer decides if that's acceptable)
   - **Risk notes** — tier (T1/T2/T3 per ADLC.md) and which sensitive areas
     from `BUGBOT.md` the diff touches
4. Link the Linear issue (from branch name or commits). No issue → stop and
   say so; the work of record rule applies.
5. Remind which label the tier needs: `t1-automerge` or `approve-merge`.
6. Do not push or open the PR unless the user asked.
