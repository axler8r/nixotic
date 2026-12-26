# Doctrine

How this configuration, and every project on these hosts, is meant to behave.
[tooling-tiers.md](tooling-tiers.md) applies the first rule to individual tools.

## The Rules

**Just Enough OS (JEOS).** The host carries the workflow spine and the rescue kit.
Everything else comes from the project.

**No Magic.** Nothing changes files, history or remotes unless you invoked it.
Exceptions must be necessary and listed in the register, with trigger, scope and
reason.

**Explicit over Implicit.** A project's `Makefile` is its service API. You,
agents and CI all call the same targets, `make help` is the contract, and a
target does only what its help line says.

`make format` is therefore the only formatter. A second one, in an editor or a
hook, can disagree with the project, and whichever wrote last wins. To format
from an editor, save first, then run `:!make format` in Neovim, or
`:sh make format` and `:reload-all` in Helix.

Feedback that changes nothing, such as linting, diagnostics and completion, is
not magic.

## Exception Register

| Exception                | Trigger                | Scope                     | Why it is necessary                                |
| ------------------------ | ---------------------- | ------------------------- | -------------------------------------------------- |
| direnv                   | `cd`                   | Repos allowed by hand     | Delivers project tools; JEOS depends on it         |
| Git LFS filters, hooks   | checkout, commit, push | Repos that use LFS        | LFS files are unusable without them                |
| `gh` credential helper   | HTTPS to GitHub        | github.com, gist          | Git authentication without stored passwords        |
| Tag signing              | `git tag`              | All repos                 | Release provenance                                 |
| Entire hooks             | commit, rewrite, push  | Repos where it is enabled | Session capture works only from hooks              |
| `nh clean`               | daily timer            | Host, old generations     | Stops the store filling the disk; keeps at least 4 |
| ClamAV, fwupd, ZFS, TRIM | timers                 | Host                      | Signature and firmware metadata, disk integrity    |

## Changing the Register

Axl decides every entry. Agents may propose one, but never add the behaviour
first. "Convenient" is not a reason. When an exception is no longer necessary,
remove the behaviour and its row together.

## Source of Truth

This document is the source of truth for the doctrine. The deployed summaries in
`files/claude/CLAUDE.md` and `files/codex/AGENTS.md`, and the one in
`.github/copilot-instructions.md`, follow it; when they disagree, update the
summaries.
