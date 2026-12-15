# Architecture decision records

A log of the decisions that shape this repository. Each record is immutable
once accepted; superseding a decision means adding a new record that
references the old one.

| ADR | Title | Status |
| --- | --- | --- |
| [0001](0001-record-architecture-decisions.md) | Record architecture decisions | Accepted |
| [0002](0002-zero-runtime-dependencies.md) | Zero runtime dependencies | Accepted |
| [0003](0003-plain-javascript-no-build-step.md) | Plain JavaScript, no build step | Accepted |
| [0004](0004-dev-container-for-local-setup.md) | Dev container for local setup | Accepted |
| [0005](0005-github-actions-for-ci-cd.md) | GitHub Actions for CI/CD | Accepted |
| [0006](0006-minimal-container-image.md) | Minimal container image | Accepted |
| [0007](0007-artifacts-not-deployments.md) | Publish artifacts, not deployments | Accepted |

## Adding a decision

1. Copy [template.md](template.md) to `NNNN-short-title.md`, using the next
   free number.
2. Fill in the sections; keep it to one page.
3. Add a row to the table above.
4. Link the record from [../README.md](../README.md) if it changes a component.
