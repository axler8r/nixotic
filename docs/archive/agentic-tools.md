# Agentic Tools, Retired

During 2026 the workstation carried four agent harnesses: Claude Code, Codex,
GitHub Copilot CLI and OpenCode. Each had its own instructions, skills, commands
and scratch space. They were experiments, and none was used the way its
configuration intended.

On 2027-01-01 Claude Code, Codex and GitHub Copilot CLI were retired, and every
agent instruction file, skill and command went with them. OpenCode and Entire
stay. Agent guidance starts again from nothing and grows from use.

This document records what was configured and what it was for. The files
themselves are at the tag `milestone/agentic-experiments`:

```bash
git ls-tree -r --name-only milestone/agentic-experiments -- files/claude files/codex .claude .github
git show milestone/agentic-experiments:files/claude/CLAUDE.md
```

## Claude Code

| What                 | Where                                     |
| -------------------- | ----------------------------------------- |
| Package              | `claude-code` in `home/workstation.nix`   |
| Deployed files       | `home/claude.nix`, from `files/claude/`   |
| Project instructions | `.claude/CLAUDE.md`, `.claudeignore`      |
| Project scaffolding  | `ax claude init`, in `ax/commands/claude` |

`home/claude.nix` deployed these files under `~/.claude/`:

| Path                                          | Purpose                                                                                                                       |
| --------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------- |
| `CLAUDE.md`                                   | Global instructions: Dev Container preference, tooling tiers, doctrine, scratchpad layout, superpowers workflow, commit rules |
| `skills/writing-git-commits/SKILL.md`         | Nested-bullet commit body format                                                                                              |
| `commands/using-dev-container.md`             | Session rules for Dockerfile-based Dev Containers                                                                             |
| `commands/using-dotnet-dev-container.md`      | The same for .NET                                                                                                             |
| `commands/using-python-dev-container.md`      | The same for Python, with `uv` and `ruff`                                                                                     |
| `commands/axler8r/{start,resume,complete}.md` | Issue-driven workflow through the GitHub MCP server                                                                           |
| `templates/project/axler8r.md`                | Project template that `ax claude init` copied into a repository                                                               |

### Intended Workflow

In projects set up with `ax claude init`, specs and plans lived in GitHub
issues, not local files:

1. `/axler8r:start` found or created an issue, ran `superpowers:brainstorming`
   on it and posted the design as an issue comment.
2. `superpowers:writing-plans` posted the plan as an issue comment.
3. `superpowers:executing-plans` or `superpowers:subagent-driven-development`
   did the work in an `issue-<n>-<slug>` worktree and commented progress on the
   issue.
4. `superpowers:requesting-code-review` posted findings as pull request review
   comments.
5. `/axler8r:complete` opened a pull request with `Closes #<n>`. Pushing and
   merging stayed manual.

Everywhere else, the global `CLAUDE.md` sent plans and specs to
`.scratchpad/claude/`.

### Outside Nix

`~/.claude/settings.json` was edited by hand or by Claude Code itself:

- Plugins: `superpowers` from claude-plugins-official and `microsoft-docs` from
  microsoftdocs/mcp, plus `pmprompt` from
  pmprompt/claude-plugin-product-management for the Synthia project only.
- Model `claude-opus-5-6`, with an effort level per model.

Fifteen skills were synced from claude.ai into `~/.claude/skills/synced/`. This
repository's `.claude/settings.local.json` allowed git, nix, nh and docker
commands and reads of `/etc`, `/nix`, `/run` and the home directory.

## Codex

| What           | Where                                 |
| -------------- | ------------------------------------- |
| Package        | `codex` in `home/workstation.nix`     |
| Deployed files | `home/codex.nix`, from `files/codex/` |

`home/codex.nix` deployed `~/.codex/AGENTS.md` and four templates in
`~/.codex/templates/`: `spec.md`, `plan.md`, `tasks.md` and `review.md`.

`AGENTS.md` defined an eight-phase loop: branch, ideate, plan, design, generate
tasks, implement tasks, review and merge. Each phase wrote to
`.scratchpad/codex/{specs,plans,tasks}/`, and the agent had to stop and ask
before deleting, moving, migrating, publishing or merging. It also carried the
tooling tiers, the doctrine and a communication style.

Outside Nix, `~/.codex/config.toml` set:

- model `gpt-6.1-terra` with high reasoning effort, and memories;
- a list of trusted projects;
- OpenAI-bundled plugins for GitHub, the browser, computer use, documents, PDF,
  spreadsheets and presentations;
- a `node_repl` MCP server from a ChatGPT desktop build in the Nix store that
  this repository never declared.

## GitHub Copilot CLI

| What                 | Where                                          |
| -------------------- | ---------------------------------------------- |
| Package              | `github-copilot-cli` in `home/workstation.nix` |
| Project instructions | `.github/copilot-instructions.md`              |
| Project skill        | `.github/skills/ax-create-tag/SKILL.md`        |

`copilot-instructions.md` restated the nixotic guidelines, the tooling tiers and
the doctrine, and sent plans, specs and tasks to `.scratchpad/copilot/`.
`ax-create-tag` walked through creating a signed, annotated tag on a recent
commit. The global gitignore ignored `copilot-instructions.md` in every
repository.

A second `copilot` binary, installed outside Nix in `~/.local/bin`, came first
on the `PATH`.

## Shared Conventions

- Each tool had its own scratch space, `.scratchpad/<tool>/`, with plans and
  specs named `<yyyymmddHHMM>-<slug>-{plan,spec}.md`.
- The tooling tiers and the doctrine were summarised once per tool and kept in
  step with `docs/` by hand.
- `files/git/gitignore` had an AI section for Copilot and Claude Code files.

## Scratch Work

The scratch space was gitignored, so its archive exists only on `ambul8r`, in
`.scratchpad/archive/`:

| Path                                        | Files   | Contents                                                                |
| ------------------------------------------- | ------- | ----------------------------------------------------------------------- |
| `claude/plans`, `claude/specs`              | 39, 26  | Claude Code plans and specs                                             |
| `claude/sdd`                                | 92      | Subagent-driven development briefs, reports and review diffs            |
| `claude/settings.local.json`                | 1       | This repository's Claude Code permissions                               |
| `codex/plans`, `codex/specs`, `codex/tasks` | 1, 2, 2 | Codex plans, specs and tasks                                            |
| `copilot/plans`, `copilot/tasks`            | 2, 9    | Copilot plans and tasks                                                 |
| `superpowers/sdd`                           | 107     | The superpowers plugin's `.superpowers/sdd/`                            |
| `wip`                                       | 1       | An unapplied security-posture patch stashed during the delta retirement |

## What Stays

- **OpenCode.** `home/opencode.nix` enables it, and
  `~/.config/opencode/opencode.json` is edited by hand. No instructions, skills
  or commands are deployed.
- **Entire.** Installed from `home/workstation.nix`. Its hooks are set up per
  repository; see the [doctrine](../doctrine.md#exception-register).
