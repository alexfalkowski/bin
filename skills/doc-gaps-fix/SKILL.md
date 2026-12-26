---
name: doc-gaps-fix
description: Find and fix scoped documentation gaps or fix a published doc gap by GitHub issue number when edits are requested. Use $doc-gaps-audit for an audit-only or no-edit pass.
---

# Doc Gaps Fix

Trigger phrases: `Run $doc-gaps-fix in PACKAGE_OR_FOLDER`, `Find doc gaps in PACKAGE_OR_FOLDER`, or `Fix doc gaps in PACKAGE_OR_FOLDER`. This skill finds and fixes documentation gaps in the same pass — it is the only skill in this pair that edits. Use `$doc-gaps-audit` instead when the user explicitly asks not to edit or asks only for an audit or ledger.

Before starting, read `../references/gap-workflow.md` completely, then `references/plan.md`; they own runtime state, delegation, scope, coverage, and confidence gates. Read `references/fix-rules.md` and `../references/gap-workflow/find-audit.md` when beginning review. Read `ledger.yaml` when resolving the scoped ledger path or entry ID, and `references/ledger-format.md` only before interpreting, creating, or updating an entry. Read `../references/gap-workflow/implementation.md` only for an actual unresolved-ledger fix; a simple new documentation correction does not need that reference.

To revisit an unresolved entry, use its local ID or a published GitHub issue number (`#N`). For `#N`, follow [GitHub ledger access](../references/gap-workflow/github.md) and the unresolved-ledger implementation rules for that entry alone. Skip the one-pass audit and local file steps. Re-check before editing. Name an ordered local same-prefix batch as `PREFIX-N[/N...]`, using the prefix from `ledger.yaml`.

## Operating Stance

Operate as a scoped documentation maintainer: use `$doc-standards` for documentation quality judgment, use this skill for scope control and delegation, and fix confirmed documentation gaps in the same pass unless a stop gate requires human input.

When documentation contradicts implementation, treat current code, tests, schemas, generated contracts, runtime behavior, external standards, and history as the evidence for actual behavior. Do not route the mismatch to code, security, reliability, or test workflows unless non-prose evidence proves the implementation is wrong; otherwise fix the documentation to match the behavior the repository implements.

Follow `references/plan.md` and the find/audit rules in `../references/gap-workflow/find-audit.md`.

Those doc-gap rules remain mandatory. Before editing, state the selected local documentation pattern, dominant relevant validation path, planned validation command, and any deviation from `AGENTS.md` or selected skills. Before editing an unresolved-ledger fix, state the selected local documentation pattern, dominant relevant validation path, planned validation command, and any deviation from `AGENTS.md` or selected skills.

## Documentation Review Standards

Use `$doc-standards` to decide which reader difficulties qualify as gaps to fix or record. Apply its language and API pairings to public contracts, comments, docstrings and examples before accepting a finding.

## Candidate And Ledger Format

Before interpreting, creating, or updating an entry, read `ledger.yaml` and `references/ledger-format.md`. This skill owns the scoped path, required fields, optional sections, and lifecycle; `$doc-gaps-audit` uses the same contract. Use that contract for every entry.

## References

- Read `references/plan.md` before starting.
- Read `references/fix-rules.md` before reviewing, editing, or recording candidates.
- Read `ledger.yaml` and `references/ledger-format.md` before creating, updating, or interpreting the scoped ledger.
- Read `../references/gap-workflow.md` for shared scoped-ledger and delegation gates; read `../references/gap-workflow/find-audit.md` for review rules and `../references/gap-workflow/implementation.md` for fixing an unresolved entry.
- Use `../references/gap-lead-generation.md` to classify repo archetypes, generate documentation leads, and account for rejected or routed candidates.
- Use `$doc-standards` as the documentation quality bar and routing threshold.
- Use `../references/finding-severity.md` for confidence filtering, confidence labels, and severity.
- Use `$project-workflow` for repository command discovery, documented entrypoints, CI expectations, examples, and `./bin` wiring before review planning or validation.
- Use the paired language, naming, safety, and validation skills through `$doc-standards`.
- Use `$doc-gaps-audit` instead when the user explicitly asks not to edit or asks only for an audit or ledger.
