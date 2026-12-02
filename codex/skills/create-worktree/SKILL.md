---
name: create-worktree
description: Must use before creating git worktree, including through a tool, script, or agent.
---

Use the current checkout by default.
Never create a git worktree unless the user explicitly requested or approved it for this task.
This also applies to tools, scripts, and other agents.
A request to create a branch or pull request does not grant permission.

If you need a worktree and lack permission, explain why, ask the user, and wait for an explicit yes.
If the user already approved it, do not ask again. Create only the worktrees the user approved.
