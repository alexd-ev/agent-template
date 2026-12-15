# Project instructions

A minimal Node.js reference project: zero runtime dependencies, ECMAScript
modules, no build step. Keep it that way unless an ADR says otherwise.

Read [docs/VISION.md](docs/VISION.md) before broadening scope, and
[docs/git-workflow.md](docs/git-workflow.md) before committing or releasing.

## Commands

| Task | Command |
| --- | --- |
| Install | `npm ci` |
| Run | `npm start` or `node index.js [name]` |
| Test | `npm test` |
| Lint Markdown | `npx --yes markdownlint-cli2 "**/*.md" "#node_modules"` |
| Run CI locally | `act -j test` |
| Install git hooks | `lefthook install` |

## Layout

- `index.js` — exports `greet(name)` and prints only when executed directly.
- `test/index.test.js` — `node:test` + `node:assert/strict`.
- `.github/workflows/` — `ci.yml` (tests on Node 22/24/26), `release.yml`
  (tag-driven GitHub Release).
- `Dockerfile` — `node:26-alpine`, `npm ci --omit=dev`, `node` user,
  exec-form entrypoint.
- `docs/` — vision, architecture, ADRs, git workflow.
- `.opencode/` — agents, commands, a script-backed git-workflow skill, and
  permission rules for OpenCode.

## Conventions

- ESM only; 2-space indent, double quotes, semicolons.
- Conventional Commits (`feat(cli): ...`, `chore(deps): ...`); squash merges.
  The `commit-msg` hook validates the format.
- User-facing changes update the `Unreleased` section of `CHANGELOG.md`.
- Architectural decisions get an ADR in `docs/architecture/decisions/`.
- Do not hand-edit `package-lock.json`; use `npm install`.
- Ask before adding any dependency, build step, or framework.
- Use Node.js built-ins (`node:test`, `node:url`) rather than packages.

## Version alignment

Node.js 26 is used by the dev container, the release workflow, and the Docker
image. `engines` requires `>=22` and CI covers 22, 24, and 26. When changing a
Node version, update all of them together — plus the required status checks on
`main`, whose names follow the CI matrix.

## Verification

Before reporting work as done:

1. `npm test` passes.
2. Markdown changed → run markdownlint on the changed files.
3. `node index.js CI` prints `Hello, CI!`.
4. Workflows changed → run `actionlint` if available.
5. Dockerfile changed → `docker build .` succeeds.

Do not commit, push, tag, or force-push unless the user asks. Never force-push.
