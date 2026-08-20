# Fail closed

When a dependency fails or a check can't run, deny and surface — never invent.

- No fabricated fallbacks for data the user will trust (refs, statuses, results).
- Auth and validation reject by default; dev-mode exceptions are explicit,
  named, and off in production.
- A silent fallback that "keeps things working" is a lie with uptime.
