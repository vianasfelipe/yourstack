# ADLC — the Agentic Development Lifecycle

A step-by-step loop from idea to verified feature. People decide what to build
and approve risky changes. Agents write the code. The pipeline proves it works.
Live status lives in Linear, Slack, and GitHub.

```
DESTINATION → DIAGNOSE → DECIDE → SPEC → ANNOUNCE → BUILD → VERIFY → repeat
```

> **Per-project:** copy this file into your repo (install.sh does it) and fill
> the `{{...}}` blocks. Everything else is the shared ritual — change it in
> your stack repo, not here.

---

## Who runs the loop

| Actor | What |
|---|---|
| **Humans** | Set the destination. Sign off T2/T3 specs. Verify anything that needs real credentials or real users. Decide what "good" looks like (eval cases). Final `approve-merge` on product work. |
| **Coordinator agent** | A persistent agent chat that owns Diagnose → Verify: diagnose, draft specs, announce, split Build into tasks, watch CI/review/proof, nudge approvals, re-diagnose. Not a one-shot chat. |
| **Implementor agents** | One task, one PR, in parallel, no shared files. Never touch production systems or secrets. |
| **IDE (human + agent)** | Hard or ambiguous design (Plan → Agent). Anything labeled `{{NEEDS_HUMAN_LABEL}}`. |
| **Verifier agents** | Machine review (Bugbot / review agents) on every PR, judged against this repo's `BUGBOT.md`. |

**Work of record: Linear. No issue, no code.**
Slack channel for announce and approvals: `{{SLACK_CHANNEL}}`.

---

## Step 1 — Set the destination

Write the ultimate goal as **problems and payoffs**, not features. One
paragraph: the problem, the solution, the measurable benefit. Every decision
gets judged against it. It should rarely change. **Humans own this.** The
coordinator never invents a new destination.

> **This repo:** {{DESTINATION — one paragraph: problem, solution, measurable benefit}}

## Step 2 — Diagnose where you are

The coordinator runs a status diagnostic on the codebase; a human confirms the
buckets. Every finding gets a severity:

| Severity | Meaning |
|---|---|
| **Critical** | Fix now, before anything else. |
| **High** | Fix before going to production. |
| **Medium** | Can be fixed after deploying. |
| **Low** | Fine if we never fix it. |

Re-run weekly and after every release (`/retro` encodes this). Findings become
Linear issues. The coordinator drafts them; humans prioritize.

## Step 3 — Decide the next move

Three options, in this order:

1. **Unblock.** Anything Critical, or anything stopping people or agents from working.
2. **Build the next feature** — the one that moves the destination most.
3. **Pay tech debt** — fold it into a feature branch when it touches the same code.

## Step 4 — Turn it into a spec

Both routes end as a Linear issue (`/spec` encodes this). Every spec includes:

- Goal / non-goals
- Testable acceptance criteria
- Relevant file paths
- Test plan
- Risk tier (T1 / T2 / T3)
- Agent-safe? (yes → cloud agent; no → IDE / `{{NEEDS_HUMAN_LABEL}}`)

Sign-off before code, by risk tier:

- **T1** (docs, tests): none
- **T2** (product code): tech lead
- **T3** ({{T3_PATHS — e.g. auth, tickets, PII, prompts, deploy}}): tech lead +
  domain reviewer, plus the client if customers will notice

## Step 5 — Announce and prioritize

The coordinator posts in `{{SLACK_CHANNEL}}`: what it is, why it matters for
the destination, priority, urgency. Plain language. No secrets. The product
owner assigns work right there.

## Step 6 — Build

- Coordinator splits the signed-off spec into small tasks: under 2 hours,
  under 100 lines, each with its own test.
- Implementor agents build one task, one PR, in parallel — never the same files.
- Hard or ambiguous design stays in the IDE.
- Every PR must pass: {{CI_GATES — lint, tests, security scans, evals}} plus
  machine review. Every PR carries **proof**: test output plus the agent's note
  on what it verified and what it could not.
- **Agents ask when the spec is unclear. Never guess.**

## Step 7 — Verify, approve, merge

1. CI green, machine review addressed, proof present.
2. Human runs the sandbox check where the change is user-visible.
3. Approver adds the label: `approve-merge` (T2/T3) or `t1-automerge` (docs/tests).
4. Label-driven squash merge; merged PRs auto-close their Linear issues.

Then back to **Step 2**.

---

## Risk tiers at merge

| Tier | What | Merge rule |
|---|---|---|
| **T1** | docs, tests | Auto-merge when checks pass (`t1-automerge`) |
| **T2** | product code | Human skims the proof, adds `approve-merge` |
| **T3** | {{T3_PATHS}} | Human review required. Plan posted before code. |

## Always human

- Destination and what "good" looks like (the eval cases)
- T2/T3 sign-offs and final `approve-merge` on product work
- Sandbox verification
- Anything labeled `{{NEEDS_HUMAN_LABEL}}`
- Tokens, deploys, production systems

Reserve **25–40% of human time** for destination, spec sign-off, verification,
and approvals. That is the human job now.
