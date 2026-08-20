# Bugbot — {{PROJECT NAME}}

Focus on **functional / safety bugs**, not style. This file is what `/review`
and machine review judge every diff against — be specific, or it catches
nothing.

## Always flag

<!-- 5–10 bars. Each one: the invariant, and what a violation looks like.
     Good example (from a real support agent): "When the ticket system is
     enabled, customer-facing refs must come from it — never invent a local ref."
     Bad example: "handle errors properly". -->

1. **{{Data truth}}** — {{which system is the source of record, and what must never be invented locally}}
2. **{{Auth fail-closed}}** — {{which endpoints must reject unauthenticated requests, and the only allowed dev-mode exception}}
3. **{{No silent loss}}** — {{which inputs must be durable, and when "done" may be marked}}
4. **{{Honesty}}** — {{what data is stale/snapshot and must not be presented as live}}
5. **{{PII}}** — {{what must never appear in logs, and which trace flags are opt-in}}
6. **{{Module boundary}}** — {{which module is the only one allowed to talk to which external service}}
7. **{{Deps}}** — {{the approved dependency set; anything outside it needs an explicit product decision}}

## Nice to catch

<!-- Known weak spots: race conditions, multi-worker assumptions, XSS surfaces. -->

## Autofix guidance

Prefer minimal patches that restore fail-closed behavior and keep the
mandatory tests (see AGENTS.md) green.
