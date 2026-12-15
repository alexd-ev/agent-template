# Architecture

This document describes the components of the project and how they interact.
It is intentionally small: the project has no runtime dependencies, so the
"architecture" is mostly about how the repository is wired together.

See [decisions/](decisions/README.md) for the architecture decision records
(ADRs) behind these choices.

## Component diagram

```mermaid
flowchart LR
  subgraph local["Local development"]
    direction TB
    developer["Developer"]
    dc["Dev container<br/>node:24-bookworm"]
  end

  subgraph app["Application"]
    direction TB
    pkg["package.json<br/>scripts · engines · files"]
    cli["index.js<br/>greet() + CLI entrypoint"]
    tests["test/index.test.js<br/>node:test"]
  end

  subgraph cicd["GitHub Actions"]
    direction TB
    ci["CI workflow<br/>ci.yml · Node 20/22/24"]
    rel["Release workflow<br/>release.yml · on v* tags"]
  end

  subgraph artifacts["Artifacts"]
    direction TB
    img["Container image<br/>node:24-alpine"]
    tar["Tarball<br/>hello-world-x.y.z.tgz"]
    ghr["GitHub Release"]
  end

  developer --> dc
  dc -->|"npm start"| cli
  dc -->|"npm test"| tests
  pkg -->|"scripts · engines"| cli
  pkg -->|"test command"| tests
  ci -->|"npm ci + npm test"| tests
  ci -->|"CLI smoke test"| cli
  rel -->|"tests + version check"| pkg
  rel -->|"npm pack"| tar
  tar --> ghr
  pkg -.->|"build context"| img
  cli -.->|"COPY into image"| img
```

## Components

| Component | Location | Responsibility |
| --- | --- | --- |
| CLI entry point | `index.js` | Exports `greet()` for reuse and tests; prints the greeting only when executed directly. |
| Tests | `test/index.test.js` | Exercises `greet()` with Node's built-in test runner. No test framework dependency. |
| Package manifest | `package.json` | Declares scripts (`start`, `test`), the supported Node version (`engines`), and the published file set (`files`). |
| Lockfile | `package-lock.json` | Pins the dependency graph — currently empty — so installs are reproducible. |
| Dev container | `.devcontainer/devcontainer.json` | Reproducible local toolchain: Node.js 24, git, editor extensions, `npm install` on create. |
| Container image | `Dockerfile`, `.dockerignore` | Production-style image: `node:24-alpine`, layer-cached install, non-root `node` user, exec-form entrypoint. |
| Release metadata | `package.json#version` + git tags | A single source of truth for the version; releases fail if the tag and manifest disagree. |
| CI workflow | `.github/workflows/ci.yml` | Installs, tests, and smoke-tests the CLI on Node.js 20, 22 and 24 for pushes and pull requests. |
| Release workflow | `.github/workflows/release.yml` | On a `v*` tag: tests, validates the version, packs the tarball, and publishes a GitHub Release. |
| Dependency updates | `.github/dependabot.yml` | Weekly grouped PRs for npm, GitHub Actions, the Docker base image, and the dev container image. |
| Git hooks | `lefthook.yml` | Pre-commit tests and Markdown lint; pre-push test run. |
| Agent configuration | `.opencode/`, `AGENTS.md` | Review subagent, slash commands, git-workflow skill with validation scripts, permission rules, and project instructions for OpenCode. |
| Documentation | `README.md`, `docs/` | Requirements, commands, intent, and design rationale. |

## Interactions

### Local development

The developer opens the repository in the dev container, so the local shell
uses the same Node.js line as CI and the container image. `npm start` invokes
the CLI entry point; `npm test` runs the test file through `node --test`.

### Continuous integration

A push or pull request triggers `ci.yml`. The workflow installs from the
lockfile with `npm ci`, runs the test suite, and checks the real binary
contract by executing `node index.js CI` and comparing the output.

### Release

Pushing a `v*` tag triggers `release.yml`. It re-runs the tests, rejects the
release if the tag does not match `package.json#version`, builds a tarball
with `npm pack`, and attaches it to a generated GitHub Release.

### Container build

`docker build .` copies only the manifest, lockfile, and `index.js` into the
image. Dependencies are installed before the source is copied so the install
layer stays cached, and the container runs as the unprivileged `node` user.

## Boundaries and constraints

- **No runtime dependencies.** Everything in the application path is Node.js
  built-in. Dependencies in `devDependencies` would not change the runtime
  contract.
- **No framework or build step.** The source runs as-is; there is no
  transpilation, bundling, or generated output to keep in sync.
- **Version alignment.** Node.js 24 is used by the dev container, the release
  workflow, and the container image; the CI matrix additionally covers 20 and 22.
- **No deployment target.** Releases produce artifacts, not deployments. That
  is a decision recorded in the ADRs, not an omission.
