# Agent instructions: single source plus thin adapters

Date: 2026-12-14

## Decision
Project rules for AI coding agents live in one file, `AGENTS.md` at the
repository root. Tool-specific files (for example `CLAUDE.md`) contain only
a pointer to it and never duplicate its rules.

## Reasons
- This is a long-lived, public, deployed site that more than one AI tool
  may edit. Rules kept only in one tool's memory are lost when switching
  tools, so the rules that matter are written in the repository.
- Duplicated rule files drift apart. One source plus thin adapters keeps
  every tool reading the same text.
- Instruction files are guidance, not enforcement. The mechanical parts
  (adapter stays thin, instruction file stays short, no credential-like
  strings) are checked by `scripts/check-agent-files.sh` in CI. Approval
  before pushing or publishing remains a human decision.

## Alternatives considered
- A separate full instruction file per tool: rejected, duplication drifts.
- A memory or agent platform service: rejected for now, the file format
  would become a lock-in; plain Markdown in git stays portable.
- No instruction file: rejected, the non-obvious constraints (API
  contract, translation behaviour, verification steps) are not inferable
  from the code alone.

## Not yet verified
- Whether each AI tool actually follows these instructions has not been
  tested end to end. Cold-start probes and a results table live in
  `docs/harness-tests/cold-start.md`; results will be recorded there with
  dates and tool versions.
