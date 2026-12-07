# `codex/skills`

## setup

The dotfiles installer initializes submodules on both fresh installs and updates.
To set up skills directly in an existing checkout, run:

```bash
git -C ~/.dotfiles submodule update --init --recursive
~/.dotfiles/codex/codex.config.sh
```

Skills local to this folder are symlinked into `~/.agents/skills` and `~/.codex/skills`.

Keep pinned skill repositories in `codex/upstream/<github-owner>/<repository>`.
The local Sakurai skill reads its guide from `codex/upstream/kociden/sakurai-skill`.
