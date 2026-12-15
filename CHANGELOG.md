# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- Document the OpenCode configuration (`.opencode/`, `AGENTS.md`) and the
  `commit-msg` hook in `README.md`.
- Upgrade to Node.js 26 across the dev container, CI matrix (22/24/26),
  release workflow, Docker image, and `engines` (`>=22`).

### Fixed

- Pre-commit Markdown lint now includes root-level files such as `README.md`
  and `CHANGELOG.md`; the JS/JSON test filter uses the same staged-file check.
- Branch protection on `main` now requires the `Node 22`/`24`/`26` checks, so
  a CI matrix change no longer leaves the required `Node 20` check pending.

## [1.0.0] - 2026-12-15

### Added

- Minimal Node.js CLI with an exported `greet()` function and an optional
  name argument.
- Tests using Node's built-in test runner (`npm test`).
- Dev container with Node.js 26, git, and editor tooling.
- CI workflow testing Node.js 22, 24, and 26 on pushes and pull requests.
- Tag-driven release workflow that publishes a GitHub Release with a
  `npm pack` tarball.
- Container image (`Dockerfile`) based on `node:26-alpine`, running as the
  unprivileged `node` user.
- Dependabot configuration for npm, GitHub Actions, Docker, and the dev
  container image.
- Lefthook hooks for tests and staged Markdown linting.
- Documentation: vision, architecture overview, architecture decision
  records, Git workflow, and security policy.
- GPL-3.0 license (`LICENSE`).

[Unreleased]: https://github.com/alexd-ev/agent-template/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/alexd-ev/agent-template/releases/tag/v1.0.0
