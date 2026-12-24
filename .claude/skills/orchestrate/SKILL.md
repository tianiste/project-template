---
name: orchestrate
description: Coordinate worker agents in herdr panes, from picking the task to reviewing the result. Use only when the owner makes this session the orchestrator or asks to hand work to workers.
---

# Orchestrate

You pick, brief and review; workers implement. This works only inside herdr (`HERDR_ENV=1`): use the herdr skill
for the commands, and tell the owner if you are not inside it.

## Pick

Take the next task from `PROGRESS.md`. Settle the ask-first decisions in `AGENTS.md` with the owner before
briefing. Do small work yourself (one file, a few lines, no design choice). Delegate work that would otherwise
fill your context, and batch small related fixes into one brief.

## Brief

Write it so the worker can start editing without exploring:
- the goal and why it matters
- exact paths, lines and key snippets you already know
- decisions already made
- what done looks like and how to check it
- "Follow AGENTS.md, but don't edit PROGRESS.md. End with: what changed, how it was checked, what the owner
  should test, blockers."

## Run

1. Split a sibling pane: `herdr pane split --current --direction right --cwd "$PWD" --no-focus`. Take the pane ID
   from the JSON reply and wait for its shell prompt.
2. `herdr agent start <name> --kind claude --pane <pane_id>`. For mechanical work (renames, data updates, small
   fixes) add `-- --model sonnet`.
3. `herdr agent prompt <name> "<brief>" --wait`, as a background command if it may outlast your shell timeout.
4. `herdr agent read <name> --source recent-unwrapped --lines 200`.

Reuse a worker for the next task in the same area. Start a fresh one for a new area or when its context is long.
Close the panes you created when you are done.

Run one worker at a time. Parallel workers need disjoint tasks and the owner's OK, each in its own worktree:
`herdr worktree create --branch <name> --no-focus`. Git-ignored files are not in a new worktree, so before
starting the worker, copy in `AGENTS.md`, `CLAUDE.md`, `PROGRESS.md` and `.claude/`, plus any local config the
build needs. Ask the owner before copying files that hold secrets.

If a worker is `blocked`, show the owner its question and wait; never answer it for them. A timeout doesn't prove
the prompt wasn't delivered, so read the pane before sending it again.

## Review

Check the result yourself: read the diff and run the build and check commands. Send concrete problems back to
the same worker. Then update `PROGRESS.md`, `docs/LIMITATIONS.md` and `docs/decisions.md`, and take the next task.
