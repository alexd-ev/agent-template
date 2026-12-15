---
description: Prepare a release (changelog, version bump, tag)
---

# Prepare a release

Prepare a $ARGUMENTS release, following `docs/git-workflow.md`. If no bump is
given, ask whether this is a patch, minor, or major release before proceeding.

1. Confirm the tree is clean and `npm test` passes.
2. Move the entries under `## [Unreleased]` in `CHANGELOG.md` into a new
   `## [x.y.z] - YYYY-MM-DD` section (today's date) and update the compare
   links at the bottom of the file.
3. Show the exact commands to run:

   ```bash
   npm version <bump>
   git push --follow-tags
   ```

Do not run `npm version`, create a tag, or push unless the user explicitly
confirms. The Release workflow publishes the GitHub Release from the tag.
