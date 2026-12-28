## Tinycast setup

Install [Tinycast](https://github.com/abue-ammar/tinycast) with
`bash macos/brew.sh --desktop` or `brew install --cask tinycast` for just the app.

In **Settings → Commands → Import Raycast Scripts**, select this directory.
Keep the `@raycast` headers so Tinycast can read command names and arguments.

To migrate settings, run **Export Settings & Data** in Raycast 2 or later.
Choose the new export in Tinycast under **Settings → Backup → Raycast Export**,
then quit and reopen Tinycast. The older exports here predate Raycast 2.

### GitHub launcher

`gh.sh` requires Bash 4 or newer for its private repository map. Install Bash
with Homebrew and ensure its `bin` directory is on the command's `PATH` before
`/bin`, so `#!/usr/bin/env bash` selects it.

Use `gh prs` to open the GitHub PR Inbox. Set either option in
`~/.gh_private_repos` to customize it. Write the filter as plain text.

```bash
PR_INBOX_FILTER='repo:octocat/Hello-World repo:octocat/Spoon-Knife'
PR_INBOX_MAX_AGE='1m'
```
