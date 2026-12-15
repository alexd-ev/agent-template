---
description: Run the full local verification suite
---

# Verify

Verify the current working tree:

1. Run `npm test`.
2. If any Markdown changed, run
   `npx --yes markdownlint-cli2 "**/*.md" "#node_modules"`.
3. Run `node index.js CI` and confirm the output is exactly `Hello, CI!`.
4. Run `git status --short` and `git diff --stat`, then summarize what changed.

Do not commit. If a step fails, show the exact command, the failing output, and
the smallest fix.
