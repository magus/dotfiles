# `codex/skills`

## setup

The dotfiles installer initializes submodules on both fresh installs and updates.
To set up skills directly in an existing checkout, run:

```bash
git -C ~/.dotfiles submodule update --init --recursive
~/.dotfiles/codex/codex.config.sh
```

Skills local to this folder are symlinked into `~/.agents/skills` and `~/.codex/skills`.
`skill-lock.json` is symlinked to `~/.agents/.skill-lock.json`.
Missing third-party skills listed in `skill-lock.json` are installed automatically.

Keep pinned skill repositories in `codex/upstream/<github-owner>/<repository>`.
The local Sakurai skill reads its guide from `codex/upstream/kociden/sakurai-skill`.

## install third-party skill

Global installs update `skill-lock.json` through `~/.agents/.skill-lock.json` symlink.
Global installs tracked in `~/.agents/.skill-lock.json`.
Commit `skill-lock.json` after adding or updating skills.

```sh
npx skills@latest add jakubkrehel/make-interfaces-feel-better \
  --skill make-interfaces-feel-better \
  --agent codex \
  --global \
  --yes
```
