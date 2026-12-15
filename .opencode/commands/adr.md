---
description: Add an architecture decision record for a decision
---

# Add an ADR

Create a new architecture decision record for: $ARGUMENTS

1. Read `docs/architecture/decisions/template.md` and the existing records to
   find the next free number.
2. Create `docs/architecture/decisions/NNNN-short-title.md` using the template:
   status `Proposed`, today's date, and concrete Context, Decision,
   Consequences, and Alternatives considered.
3. Add a row to the table in `docs/architecture/decisions/README.md`.
4. If the decision changes a component or interaction, update
   `docs/architecture/README.md` too.
5. Do not mark the record `Accepted`; leave that to the reviewers.
