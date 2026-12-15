# Project Vision

## Vision statement

A **reference-grade starter project** that shows the smallest honest version
of a modern Node.js repository: source, tests, dev container, CI/CD and a
container image — each in a single, readable file.

The goal is not to build a useful program. It's to be the answer to
"what does a well-set-up Node project look like in ten minutes?" — with no
framework, no dependencies, and nothing to un-learn when you replace the
hello world with real code.

## Problem

Starter projects tend to fail in one of two ways:

- **Too empty** — `npm init` and a `console.log`, leaving out tests, CI,
  containers and reproducibility.
- **Too heavy** — a full framework, dozens of dependencies and generated
  config that hide the decisions a new project actually needs to make.

Both make it hard to see which practices are essential and which are
incidental.

## Who this is for

- Developers starting a new Node.js project who want a clean baseline.
- Maintainers standardising repositories across a team or org.
- Anyone evaluating tooling — the project is small enough to read end to end.

## Principles

1. **Zero runtime dependencies.** Every behaviour is Node.js or Docker
   built-in. Dependencies are a decision, not a default.
2. **One file, one concern.** Tests, CI, release, container and dev
   environment each live in the conventional location with no indirection.
3. **Reproducible everywhere.** The same Node version runs in the dev
   container, CI and the image; `package-lock.json` is committed.
4. **CI is the contract.** If the pipeline is green, the project runs.
   Nothing is "verified locally".
5. **Copy, then delete.** The hello world is a placeholder. Forkers should
   be able to remove what they don't need without unwinding a framework.

## Scope

### In scope

- A minimal, testable Node.js entry point.
- Dev container configuration for a consistent local environment.
- CI on supported Node versions and a tag-driven release workflow.
- A production-style Docker image (non-root, layer-cached, exec-form entrypoint).
- Documentation that states requirements, commands and release steps.

### Out of scope

- Application features beyond greeting output.
- Frameworks, bundlers, transpilers or TypeScript.
- Deployment targets — the release workflow produces artifacts, not deploys.
- Package publishing to npm, observability, or scaling concerns.

## Success criteria

- A newcomer can go from clone to a passing test in under five minutes.
- CI passes on every supported Node.js line (currently 20, 22, 24).
- The Docker image adds only a few megabytes over the base image.
- Cutting a release requires one command and no manual steps.
- The entire repository can be read and understood in one sitting.

## Roadmap

The project is feature-complete by design. Future changes should be limited
to keeping it current:

- Track Node.js LTS releases (image tags, CI matrix, `engines`).
- Update GitHub Actions and base images as new majors ship.
- Keep documentation aligned with the workflows it describes.

Anything larger belongs in the project that adopts this template, not here.
