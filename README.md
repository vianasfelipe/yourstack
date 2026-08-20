# yourstack

**gstack is Garry's stack. pstack is poteto's. This one is yours.**

Everyone is publishing their personal agent setup and expecting you to adopt
their naming, their culture, their workflow. yourstack goes the other way: it
is a template for minting your *company's own* agent engineering stack — your
name, your values, your rituals — instead of cloning someone else's.

Fork it, name it (`acme-stack`), tune it, and install it into every repo your
team owns. Built for Cursor today (`.cursor/` rules and commands); the ideas
port to any agent harness.

## The one idea everything follows from

> **The ritual is shared. The judgment is local.**

- The *ritual* — how work flows from idea to production — is the same across
  all your repos, defined once in your stack.
- The *judgment* — what is dangerous, how to run tests, what decisions are
  frozen — is different in every repo, defined in per-project files the
  ritual reads at runtime.

Commands contain zero project-specific rules. `/review` doesn't know your
domain; it reads the target repo's own `BUGBOT.md` and judges the diff
against *that*. Same ritual everywhere, different judgment per repo.

## The loop — four commands

```
/spec  →  /build  →  /review  →  /deploy
```

1. **`/spec`** — turn vague intent into a backlog-ready issue: the why, scope
   with explicit non-goals, read the code first, testable acceptance
   criteria, a risk tier. Rule: **no issue, no code.**
2. **`/build`** — implement a signed-off spec: pick a playbook, work in small
   tested slices, stop at ambiguity instead of inventing behavior, capture
   proof as you go.
3. **`/review`** — walk the diff against the repo's own safety bars
   (`BUGBOT.md`) plus universal checks. P0/P1/P2 findings with file:line, or
   one honest line saying it's clean.
4. **`/deploy`** — three gates: ready (tests green with pasted output), PR
   (honest test plan, risk tier, the right merge label), merge-and-verify
   (merged-but-unverified is not deployed).

## The three layers underneath

```
commands/     WHAT you type   — 4 thin entry points
playbooks/    HOW             — rituals per kind of work, picked at runtime
principles/   WHY             — named values, cited by everything above
```

- **Principles** (5 to start): `prove-it-works`, `fail-closed`,
  `smallest-change`, `ask-dont-guess`, `root-causes`. Ten lines each,
  quotable, **binding** — violating one is a review finding, not a style
  opinion. Rewrite them in your company's voice; that's the point.
- **Playbooks** (2 to start): `feature` and `bug-fix`. `/build` picks one by
  the shape of the work. When neither fits, that gap is the signal to write
  the next one. **Depth = new playbook files, never fatter commands.**
- **Commands**: thin. They sequence phases and point at principles,
  playbooks, and the per-project contracts.

![architecture](diagrams/yourstack-architecture.png)

## Per-project files (the local judgment)

Seeded once per repo from `templates/`, then owned by that repo forever:

| File | Holds |
|---|---|
| `ADLC.md` | the repo's **destination** (one paragraph every decision is judged against) and its T3 high-risk paths |
| `BUGBOT.md` | 5–10 concrete safety bars machine review must always flag — specific or useless |
| `AGENTS.md` | how to run locally, the mandatory test commands, the do-not list |
| `.cursor/rules/project.mdc` | frozen decisions agents must not reopen |

## Risk tiers

| Tier | What | Merge rule |
|---|---|---|
| **T1** | docs, tests | auto-merge when checks pass |
| **T2** | product code | human skims the proof, applies `approve-merge` |
| **T3** | the repo's sensitive paths | plan posted before code + domain review |

Humans always keep: the destination, what "good" means (eval cases), T2/T3
sign-offs, tokens, deploys, production.

## Getting started

**1. Mint your stack.** Use this repo as a template (or fork it). Name it
after your team — `acme-stack`. Then make it yours:

- Rewrite `principles/` in your voice — keep, cut, add. Five is a good number.
- Adjust the commands and `ADLC.md` template to match how you actually gate
  merges (labels, CI names, tracker).
- Add the playbooks your work actually needs.

**2. Install it into a repo.**

```bash
./install.sh /path/to/your-repo
```

Syncs the shared layer into `.cursor/` (re-run any time to update) and seeds
the per-project files only if missing — it never overwrites local judgment.

**3. Fill in the seeded files.** The `{{...}}` blocks in `ADLC.md`,
`BUGBOT.md`, `AGENTS.md`, and `project.mdc` are the 30 minutes of thinking
that make everything else work.

## Roadmap

- **Router** — a single `/yourco-mode` entry point that reads the request and
  dispatches to the right command + playbook (the pstack `poteto-mode`
  pattern).
- **Retro loop** — `extras/retro.md` promoted into the core: a weekly
  re-diagnose that proposes edits to the contracts. The retro that doesn't
  update the contracts is just a diary.
- **Cursor plugin format** — `.cursor-plugin/` packaging so a company stack
  installs via a team marketplace instead of a script.

## Lineage

The command interrogation structure is adapted from
gstack (MIT, © Garry Tan); the principle-as-file and
playbook patterns from pstack (© poteto / Cursor); the loop and risk tiers
from a production agentic-development lifecycle running at a real company.
All content here is rewritten; no upstream text is redistributed. The
shared-ritual/local-judgment split is this project's own contribution.

## License

MIT — see [LICENSE](LICENSE).
