# Build

Implement a signed-off spec. Entry point for writing code.

## Preconditions

1. There is a spec — a Linear issue with goal, acceptance criteria, and test
   plan. No issue → stop and run `/spec` first (no issue, no code).
2. Read the spec, `AGENTS.md`, and the principles in `.cursor/principles/`.
   They are binding, not decoration.

## Pick the playbook

Read the matching playbook in `.cursor/playbooks/` and follow it:

- New or changed behavior → `feature.md`
- Something is broken → `bug-fix.md`
- Neither fits → say so and proceed with judgment; note the gap (a missing
  playbook is a finding for the stack repo).

## While building

- Work in slices sized per `principles/smallest-change.md`; keep the
  mandatory tests green after each slice.
- Spec unclear at any point → `principles/ask-dont-guess.md`. Stop at the
  fork; never invent behavior.
- Capture proof as you go (`principles/prove-it-works.md`) — the output you
  paste at review time, not a memory of it.

## Exit

Done means: acceptance criteria demonstrably met, tests green, proof
captured. Then run `/review` before offering the work for merge.
