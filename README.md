# Project template

Starting point for a new project of any stack: agent instructions, a progress ledger, and decision and limitation
docs.

| File | Purpose |
|------|---------|
| `AGENTS.md` | Agent instructions, loaded every session, so it holds only what every task needs |
| `CLAUDE.md` | Imports `AGENTS.md` |
| `PROGRESS.md` | Handoff between sessions: resume section, milestones, verification status, sources, session log |
| `docs/decisions.md` | Architecture and other decisions: options, recommendation, the owner's choice |
| `docs/LIMITATIONS.md` | Known limitations |
| `.claude/skills/orchestrate/` | Coordinating worker agents in herdr; loaded only when used |
| `.claude/skills/herdr/` | Herdr skill (refresh with `herdr --skill > .claude/skills/herdr/SKILL.md`) |
| `setup.sh`, `setup.ps1` | One-time setup after cloning; they delete themselves |

## Use it

```bash
git clone https://github.com/tianiste/project-template my-project
cd my-project
./setup.sh "My Project"        # Windows: .\setup.ps1 -Name "My Project"
```

Setup fills the project name, git-ignores the agent files, and points `origin` at `my-project` under the same
account. Commit, then start an agent: it fills the remaining placeholders from the code and asks about the rest.

The agent files are not in Git after setup, so copy them yourself to another machine or worktree.

## Optional project rules

Copy any that apply into "Project rules" in `AGENTS.md`:

- Third-party tools are comparison evidence only: don't scrape their output, call their internal endpoints or copy
  their values.
- No automation of gameplay or trading: the product advises, it does not act.
- Never block the UI or game thread: network, disk and heavy work run off it.
- Never launch or control the game; the owner does in-game checks.
- The owner does live API checks with a real key.
