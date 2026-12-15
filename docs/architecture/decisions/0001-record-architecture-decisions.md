# 0001. Record architecture decisions

- **Status:** Accepted
- **Date:** 2026-12-15
- **Deciders:** Project maintainers

## Context

This repository is meant to be read, copied, and adapted. Its value comes from
its choices being visible, not just its code. Without a written record,
future readers cannot tell whether a missing feature is an oversight or a
deliberate constraint.

## Decision

Record every significant architectural decision as a numbered ADR in
`docs/architecture/decisions/`, following the template in that directory.

## Consequences

- Contributors have a place to justify trade-offs and reference them in
  reviews.
- The repository gains a small amount of documentation to keep current.
- ADRs are immutable; changing course requires a new record, which preserves
  history.

## Alternatives considered

- **No ADRs, rely on commit messages** — cheaper, but rationale is scattered
  and hard to discover.
- **A single design document** — easy to start, but diverges from the
  decisions it describes as it is edited.
