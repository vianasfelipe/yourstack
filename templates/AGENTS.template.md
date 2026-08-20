# Agent guide — {{PROJECT NAME}}

## What this repo is

{{Two sentences: what it does, for whom, core stack.}}

## How to run (local)

```bash
{{setup + run commands — copy-paste ready}}
```

## Mandatory tests (offline, no secrets)

```bash
{{the commands every change must keep green}}
```

## Production contract

{{Link the docs an agent must read before touching sensitive behavior, and
name the source-of-record systems.}}

## SDLC

See `ADLC.md`. Work flows Linear → PR → CI + machine review → merge
(`approve-merge` or `t1-automerge`).

## Do not

- Commit `.env` or tokens
- {{repo-specific never-do items — the shorter and sharper, the better}}
