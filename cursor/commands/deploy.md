# Deploy

Take a built, reviewed branch to merged and live. Entry point for shipping.

## Gate 1 — Ready?

1. `/review` was run and P0/P1 findings are fixed. Not run → run it now.
2. Mandatory tests (`AGENTS.md`) green — paste real output, don't assert it.
3. Proof of acceptance criteria captured (see `principles/prove-it-works.md`).
4. Linear issue linked from the branch or commits. Missing → stop.

## Gate 2 — PR

Draft and open the PR (with the user's go-ahead):

- **Title** — why-focused
- **Summary** — 1–3 bullets
- **Test plan** — what ran, plus what could NOT be verified and why
- **Risk tier** — T1/T2/T3 per `ADLC.md`, and which `BUGBOT.md` bars the
  diff touches
- Label per tier: `t1-automerge` (docs/tests) or `approve-merge` (human gate)

## Gate 3 — Merge and verify

1. CI green + machine review addressed. A red check is a stop, not a retry
   button (see `principles/root-causes.md`).
2. T2/T3: a human adds `approve-merge` after skimming the proof — never
   self-apply the label.
3. After merge: confirm the Linear issue closed, and run the project's
   post-deploy check if `AGENTS.md` defines one (health endpoint, smoke
   test). Merged-but-unverified is not deployed.

## Never

- Deploy secrets or touch production systems without the human steps
  `ADLC.md` reserves for humans.
- Merge with a failing or skipped mandatory test "to fix forward".
