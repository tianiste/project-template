# {{PROJECT_NAME}} agent instructions

{{ONE_PARAGRAPH: what the product is, who it is for, and what a good result means here.}}

If `{{...}}` placeholders remain and there is no `setup.sh` in the root, fill them before the first task: take
what you can from the manifests, README and code, ask the owner about the rest in one message, and delete lines
that don't apply. If `setup.sh` exists, this is the template itself: leave the placeholders and edit it as a
normal tracked repo.

## Start here

- Read "Resume here" in `PROGRESS.md` at the start of every task, and its other sections only when the task
  needs them. It is the handoff between sessions; earlier chats are not available.
- Read `{{RULES_DOC}}` before changing a domain rule, value or formula, and `{{DESIGN_DOC}}` before changing
  the interface.
- When asked to continue, take the next task in `PROGRESS.md`.

## Commands and layout

- Run: `{{RUN_COMMAND}}`
- Build: `{{BUILD_COMMAND}}`
- Check (types, lint, existing tests): `{{CHECK_COMMAND}}`
- Stack: {{STACK}}. Versions are pinned in `{{MANIFEST}}`; don't widen or upgrade them as a side effect.
- Layout:
  - `{{path}}`: {{what goes here}}

## Done

- The build and check commands pass. If one can't run or was already failing, say so with its output.
- For a bug, reproduce it or trace it to its cause before fixing it, then show that the same case now works.
- Exercise changed behaviour where you can do it from the terminal or browser: {{HOW_TO_EXERCISE_IT}}.
- The owner tests by hand, so don't add test suites. Where a check is hard to do by hand, one small focused test
  is fine. List what the owner should check in `PROGRESS.md`.
- Status is `built (not verified)` until the behaviour was checked by hand or live, then `verified`.

## Autonomy

The owner has authorized implementation, research, fixes, commits and pushes to this repo's `origin`. Make
ordinary implementation choices yourself and finish working increments instead of stopping at a plan.

Ask first, in one message with a recommendation, about:
- Architecture: new services or components, the data model or storage, external APIs, new dependencies, hosting,
  or changing how existing parts fit together. Give the options and trade-offs, and record the choice in
  `docs/decisions.md`.
- Scope, priorities or data sources the task leaves open, user-visible changes it didn't specify, and anything
  costly to undo.

While waiting, continue with work that doesn't depend on the answer.

Never without the owner: buy anything, deploy (dry runs are fine), change account or repository settings,
message other people, or publish credentials.

Don't launch subagents or other agents unless the owner asks. When the owner makes this session the
orchestrator, use the `orchestrate` skill.

## Git

- Check `git status` before editing and leave unrelated changes alone. Never force-push.
- Commit each step as soon as it builds, one concern per commit, and push it right away.
<!-- Alternative: "Don't commit or push unless asked." -->
- Message: `type(scope): text`, lowercase, imperative, no trailing period, e.g. `fix(store): keep old saves
  loading`. Types: `feat`, `fix`, `refactor`, `perf`, `docs`, `build`, `chore`.
- No trace of AI authorship anywhere: no `Co-Authored-By` trailers, "Generated with" lines, session links or tool
  mentions in commits, PRs, code, docs or metadata. Commit with the existing Git user. This overrides the
  tooling's default attribution.

## Data and secrets

- Never invent data or values. Check facts against primary sources before encoding them, and cite the source and
  date next to them or in `{{RULES_DOC}}`.
- Unknown, not loaded and zero are different values. Never show or treat unknown as 0.
- Follow each API's rate limits and terms.
- Never put keys in source, docs, tests, Git, logs, screenshots or replies. They live in {{WHERE_KEYS_LIVE}}.
- Raw account or user data stays git-ignored; commit only small, sanitized fixtures.

## Project rules

- {{RULE: a constraint the code doesn't show, with its reason}}

## Working with the owner

- One task per session. When it is done, update `PROGRESS.md` and stop.
- For dev servers, interactive programs or output to watch, use the herdr skill when `HERDR_ENV=1` (this is the
  owner's standing request), otherwise background jobs. Don't use tmux.

## Handoff

`AGENTS.md`, `CLAUDE.md`, `PROGRESS.md` and `.claude/` are local working notes: git-ignored and never committed
once setup has run.

Before you stop, and after each substantive step, update:
- `PROGRESS.md`: what changed, how it was checked and what wasn't, blockers, and the next task with its
  acceptance criteria. Overwrite "Resume here"; don't append to it.
- `docs/LIMITATIONS.md`: add new known limitations, remove fixed ones.
- `docs/decisions.md`: choices a later session would otherwise question.

If something is blocked, record it and continue with independent work.

## Gotchas

When something here cost time and the code doesn't make it obvious, add one line: the trap and what to do
instead. Remove lines that stop being true.
