## Raycast scripts

https://github.com/raycast/script-commands

`gh.sh` requires Bash 4 or newer for its private repository map. Install Bash
with Homebrew and ensure its `bin` directory is on Raycast's `PATH` before
`/bin`, so `#!/usr/bin/env bash` selects it.

Use `gh prs` to open the GitHub PR Inbox. Set either option in
`~/.gh_private_repos` to customize it. Write the filter as plain text.

```bash
PR_INBOX_FILTER='repo:octocat/Hello-World repo:octocat/Spoon-Knife'
PR_INBOX_MAX_AGE='1m'
```
