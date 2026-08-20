# Playbook: feature

New or changed behavior, built from the spec's acceptance criteria.

1. **Shape the data first.** Name the types/structures the feature needs
   before writing logic. If the shape is wrong, everything after it is rework.
2. **Slice vertically.** Build the thinnest end-to-end path through one
   acceptance criterion, prove it works, then widen. Never build all layers
   horizontally and integrate at the end.
3. **Order by risk.** Do the criterion most likely to invalidate the design
   first — cheap to learn you're wrong at slice one.
4. **Test with each slice**, not after all of them. Mandatory tests
   (`AGENTS.md`) stay green at every step.
5. **Stop at the spec's edge.** Adjacent improvements you notice become notes
   for a new issue, not scope creep (see `principles/smallest-change.md`).
