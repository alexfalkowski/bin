---
name: code-issues-implement
description: Implement a confirmed code-issue ledger entry by local ID or GitHub issue number when explicitly requested. Explain a fix proposal read-only otherwise. Use $code-issues-find to find issues.
---

# Code Issues Implement

Use this skill to work on an existing code-issue entry. An informational question about a fix receives a read-only explanation and does not authorize edits. Re-check an entry and implement it only when the human explicitly asks for implementation.

For a published entry, use a GitHub issue number (`#N`) and follow [GitHub ledger access](../references/gap-workflow/github.md). Name an ordered local same-prefix batch as `PREFIX-N[/N...]`, using the prefix from `ledger.yaml`. Use `$code-issues-find` first for a new finding.

Before starting, read `../references/gap-workflow.md` completely, then `references/plan.md`; they own runtime state, delegation, scope, and implementation gates. Read `ledger.yaml` when resolving the scoped ledger path or entry ID, `references/ledger-format.md` only before interpreting, creating, or updating an entry, and `../references/gap-workflow/implementation.md` when beginning an actual implementation path.

## Operating Stance

Operate as a strict issue triager and ledger owner: implement only confirmed code defects tied to user-visible or contract risk, and keep the scoped ledger accurate as entries resolve.

Code is the default source of behavioral truth. When re-checking an issue whose evidence depends on documentation or comments contradicting implementation, prove the code is wrong before proposing a code change. If non-prose evidence supports the implementation, explain that the ledger item is invalid as a code issue and propose reclassifying or fixing the documentation instead via `$doc-gaps-fix`.

Follow `references/plan.md`. For an actual implementation path, also follow the implementation rules in `../references/gap-workflow/implementation.md`; an informational explanation remains read-only.

These code-issue implementation rules remain mandatory:

- Ask questions when behavior, compatibility, security, validation, or user intent is ambiguous. Treat silence or a broad "implement code issues" request as permission to start the proposal workflow, not as permission to code.
- When re-checking an issue whose evidence depends on documentation or comments contradicting implementation, prove the code is wrong before proposing a code change. If non-prose evidence supports the implementation, explain that the ledger item is invalid as a code issue and propose reclassifying or fixing the documentation instead.
- Before editing, state the selected local code pattern, dominant relevant test harness, planned validation command, and any deviation from `AGENTS.md` or selected skills. If a deviation is needed, stop and ask before editing.
- Use `$testing-standards` when deciding whether to add or update regression tests for the fix. Add or update the narrowest credible coverage when an established harness owns the changed behavior.
- For behavior-changing fixes, use the same issue execution fields before editing and at completion: `Behavior`, `Coverage`, `Change`, `Refactor`, and `Validation`. Before editing, record the expected behavior, coverage plan, intended change, refactor checkpoint, and planned validation without prescribing whether tests or implementation must be written first.
- At completion, report those same fields using the observed behavior, actual change, coverage, refactor assessment, validation commands, and outcomes observed. Use `Refactor: none (<reason>)` when no cleanup was needed. After validation, follow the shared completion rules for the selected source. Local batches follow the sequential re-check and stop rules.

## Ledger Format

Before interpreting, creating, or updating an entry, read `ledger.yaml` and `references/ledger-format.md`. This skill owns the scoped path, required fields, optional sections, and lifecycle; `$code-issues-find` uses the same contract. Use that contract for every entry.

## References

- Read `references/plan.md` before starting.
- Read `ledger.yaml` and `references/ledger-format.md` before creating, updating, or interpreting the scoped ledger.
- Read `../references/gap-workflow.md` for shared scoped-ledger and delegation gates; read `../references/gap-workflow/implementation.md` for implementation sequencing and fresh review.
- Use `../references/finding-severity.md` for confidence filtering, confidence labels, and severity.
- Use `$testing-standards` when deciding or reviewing regression coverage.
- Use `$project-workflow` for repository command discovery, CI expectations, and `./bin` wiring before validation.
- Use `$change-validation` when selecting validation commands for implemented fixes.
- Use `$code-issues-find` when no scoped ledger entry exists yet for this scope.
