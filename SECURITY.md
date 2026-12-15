# Security policy

## Supported versions

| Version | Supported |
| --- | --- |
| 1.x | Yes |
| Older | No |

Only the latest release on `main` is supported. There are no maintenance
branches; fixes ship as a new patch release (see
[docs/git-workflow.md](docs/git-workflow.md#hotfixes)).

## Reporting a vulnerability

Please **do not open a public issue**. Report vulnerabilities privately through
GitHub's private vulnerability reporting:

<https://github.com/alexd-ev/agent-template/security/advisories/new>

If that is unavailable, contact the maintainers through the repository's
listed owner and ask for a private channel before sharing details.

Include as much of the following as you can:

- A description of the issue and its impact.
- Steps to reproduce, with the version or commit affected.
- A proof of concept or exploit path, if one exists.
- Any suggested fix or mitigation.

## What to expect

- **Acknowledgement** within 3 business days.
- **Triage and severity assessment** within 7 business days, including whether
  the report is in scope.
- **A fix or mitigation plan** communicated before any public disclosure.
- **Credit** in the release notes, unless you ask to stay anonymous.

Timelines are targets for a small project, not a contractual agreement. We
will keep you informed if a fix takes longer.

## Scope

This is a minimal demonstration project with no runtime dependencies, so the
most relevant surface is the surrounding tooling:

### In scope

- The application code (`index.js`) and its handling of command-line input.
- The container image: base image, user permissions, build arguments, and
  entrypoint.
- CI/CD workflows: overly broad `permissions`, script injection through
  untrusted input, and leaked secrets.
- Dev container configuration and dependency update configuration.

### Out of scope

- Vulnerabilities in Node.js, Docker, GitHub Actions, or the base image that
  are not caused by choices in this repository — report those upstream.
- Issues that require an already-compromised host, maintainer account, or
  repository settings outside this repository.
- Denial of service from running the CLI with unusual arguments.
- Findings from automated scanners with no demonstrated impact.

## Security practices in this repository

- No runtime dependencies; `npm ci` installs from a committed lockfile.
- Workflows use least-privilege `permissions` and pin actions to major
  versions.
- The container runs as the unprivileged `node` user with an exec-form
  entrypoint.
- Dependabot keeps dependencies, actions, and images current on a weekly
  schedule.
- Releases are built from tags and fail if the tag does not match the
  manifest version.
