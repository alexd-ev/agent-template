# hello-world

A minimal Node.js hello world project: source, tests, dev container, CI/CD
and a container image in one small repository.

## Documentation

See [docs/](docs/README.md) for the vision, the component diagram, and the
architecture decision records.

## Requirements

- Node.js 20 or newer

## Dev container

The project ships with a dev container based on the official Node.js 24
image, so no local Node install is needed.

- VS Code / Cursor: run **Dev Containers: Reopen in Container**
- CLI: `devcontainer up --workspace-folder .` then
  `devcontainer exec --workspace-folder . npm start`

## Run

```bash
npm start
# or
node index.js
```

Pass a name as an argument:

```bash
node index.js Alex
# => Hello, Alex!
```

## Test

```bash
npm test
```

## Git hooks

Hooks are managed with [lefthook](https://github.com/evilmartians/lefthook)
and configured in `lefthook.yml`:

```bash
brew install lefthook   # or another install method from the lefthook docs
lefthook install
```

- `pre-commit` — runs the tests when JS/JSON files change and lints staged
  Markdown with the pinned `markdownlint-cli2` version.
- `pre-push` — runs the test suite.
- `commit-msg` — validates Conventional Commit messages with the script from
  the [git-workflow skill](.opencode/skills/git-workflow/SKILL.md).

## OpenCode setup

The repository ships project-level configuration for
[OpenCode](https://opencode.ai), so agents start with the project's rules and
tooling instead of guessing.

- [`AGENTS.md`](AGENTS.md) — instructions loaded automatically in every
  session: commands, layout, conventions, Node version alignment, and the
  verification checklist.
- [`.opencode/opencode.json`](.opencode/opencode.json) — permission rules:
  pushing, tagging and `npm install` ask first; force-push and `npm publish`
  are denied.
- [`.opencode/agents/reviewer.md`](.opencode/agents/reviewer.md) — read-only
  review subagent: edits denied, read-only git commands allowed, findings
  reported by severity.
- `.opencode/commands/` — slash commands:
  - `/verify` — tests, Markdown lint, CLI smoke test, and a change summary.
  - `/adr` — creates the next architecture decision record from the template.
  - `/release` — prepares the changelog and version bump; never tags or pushes
    without confirmation.
- `.opencode/skills/git-workflow/` — on-demand skill for branches, commits and
  releases, with scripts that validate branch names and Conventional Commit
  messages. The message validator also runs from the `commit-msg` hook.

OpenCode reloads these files live. Use `@git-workflow` to load the skill
explicitly, or ask for the reviewer subagent by name. Nothing here affects
running the project without OpenCode.

## Docker

```bash
docker build -t hello-world .
docker run --rm hello-world
# => Hello, World!

docker run --rm hello-world Alex
# => Hello, Alex!
```

The image is based on `node:24-alpine`, installs dependencies with
`npm ci --omit=dev`, and runs as the unprivileged `node` user.

## CI/CD

GitHub Actions workflows live in `.github/workflows`:

- **CI** (`.github/workflows/ci.yml`) — on pushes to `main`, pull requests and
  manual dispatch: installs with `npm ci`, runs the tests and a CLI smoke test
  on Node.js 20, 22 and 24.
- **Release** (`.github/workflows/release.yml`) — on tags like `v1.0.0`: runs
  the tests, checks the tag matches `package.json`, packs the tarball with
  `npm pack` and publishes a GitHub release with generated notes.
- **Dependabot** (`.github/dependabot.yml`) — weekly grouped update PRs for
  npm, GitHub Actions, the Docker base image and the dev container image.

To cut a release:

```bash
npm version patch   # bumps version and creates the v* tag
git push --follow-tags
```

### Run workflows locally

[`act`](https://github.com/nektos/act) executes the workflows in Docker using
the settings in [`.actrc`](.actrc):

```bash
act -j test                              # CI test job, every matrix entry
act -j test --matrix node-version:24     # a single Node.js version
act workflow_dispatch                    # CI via the manual trigger
```

The release workflow can be exercised with the sample tag event:

```bash
act push -W .github/workflows/release.yml -e .github/act/tag.json
```

It will stop at the final `gh release create` step without a `GH_TOKEN`.

## License

Released under the [GNU General Public License v3.0](LICENSE)
(`GPL-3.0-only`). See [LICENSE](LICENSE) for the full text.
