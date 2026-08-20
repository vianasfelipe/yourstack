# Retro

Weekly re-diagnose (ADLC Step 2, on a schedule). Run at week's end or after a
release.

## Step 1 — Gather (last 7 days unless the user says otherwise)

- `git log` for the window: commits, authors, files changed, insertions/deletions
- Test-vs-production LOC ratio in the window's commits
- Hotspots: files changed most often (repeat churn = design smell or bug nest)
- PRs merged, PRs stuck, CI failures and their causes
- Linear: issues closed vs. opened; anything In Progress for more than a week

## Step 2 — Diagnose

Classify what you find using the ADLC severity table (Critical / High /
Medium / Low). Look specifically for:

- **Drift** — code that no longer matches the contracts in `AGENTS.md`,
  `BUGBOT.md`, or the project rules. Drift is a High by default.
- **Loop health** — did work flow issue → PR → proof → merge, or did drive-by
  changes bypass the loop? Name them.
- **Eval/test gaps** — behavior that changed with no new test or eval case.
- **Friction** — anything a human did twice by hand that a command or
  automation should own.

## Step 3 — Output

- One-paragraph summary: the week in plain language
- Findings table: severity, finding, evidence (file/PR/issue), proposed action
- Draft Linear issues for every Critical and High (title + 2-line body);
  offer to file them
- One **learning** worth keeping: propose the smallest edit to `AGENTS.md`,
  `BUGBOT.md`, or a rule that would have prevented this week's worst finding.
  The retro that doesn't update the contracts is just a diary.
