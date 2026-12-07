#!/bin/bash



stderr() {
  echo "$@" >&2
}

run() {
  stderr "$(color -f bright_green '❯')" "$@"
  "$@"
}

link_path() {
  src="$1"
  tgt="$2"

  stderr "linking [$src] → [$tgt]"
  ln -sfn "$src" "$tgt"
}

cleanup_broken_skill_links() {
  skills_dir="$1"

  [ -d "$skills_dir" ] || return

  find "$skills_dir" -maxdepth 1 -type l | while read -r link; do
    target="$(readlink "$link")"
    case "$target" in
      "$src_dir"/skills/*)
        if [ ! -e "$link" ]; then
          stderr "removing broken skill link [$link] → [$target]"
          rm "$link"
        fi
        ;;
    esac
  done
}

stderr "symlink codex config"

src_dir="$HOME/.dotfiles/codex"
codex_dir="$HOME/.codex"
agents_dir="$HOME/.agents"

mkdir -p "$codex_dir"
mkdir -p "$agents_dir"
mkdir -p "$codex_dir/skills"
mkdir -p "$agents_dir/skills"

link_path "$src_dir/config.toml" "$codex_dir/config.toml"
link_path "$src_dir/AGENTS.md" "$codex_dir/AGENTS.md"

cleanup_broken_skill_links "$codex_dir/skills"
cleanup_broken_skill_links "$agents_dir/skills"

for skill_dir in "$src_dir"/skills/*; do
  [ -d "$skill_dir" ] || continue

  skill_name="$(basename "$skill_dir")"

  target="$codex_dir/skills/$skill_name"
  mkdir -p "$(dirname "$target")"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    stderr "⚠️ SKIP $skill_name (exists at $target)"
  else
    link_path "$skill_dir" "$target"
  fi

  target="$agents_dir/skills/$skill_name"
  mkdir -p "$(dirname "$target")"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    stderr "⚠️ SKIP $skill_name (exists at $target)"
  else
    link_path "$skill_dir" "$target"
  fi
done
