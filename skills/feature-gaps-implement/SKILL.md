---
name: feature-gaps-implement
description: Implement a confirmed feature-gap ledger entry by local ID or GitHub issue number when explicitly requested. Explain a proposal read-only otherwise. Use $feature-gaps-find to find feature gaps.
---

# Feature Gaps Implement

Use this skill to work on an existing feature-gap entry. An informational question about a proposal receives a read-only explanation and does not authorize edits. Re-check an entry and implement it only when the human explicitly asks for implementation.

For a published entry, use a GitHub issue number (`#N`) and follow [GitHub ledger access](../references/gap-workflow/github.md). Name an ordered local same-prefix batch as `PREFIX-N[/N...]`, using the prefix from `ledger.yaml`. Use `$feature-gaps-find` first for a new finding.

Before starting, read `../references/gap-workflow.md` completely, then `references/plan.md`; they own runtime state, delegation, scope, and implementation gates. Read `ledger.yaml` when resolving the scoped ledger path or entry ID, `references/ledger-format.md` only before interpreting, creating, or updating an entry, and `../references/gap-workflow/implementation.md` when beginning an actual implementation path.

## Operating Stance

Operate as a scoped product implementer: implement only the confirmed feature with the smallest clear change that preserves existing public behavior unless the human explicitly approved a compatibility break.

These feature implementation rules remain mandatory:

- Before implementation, re-check the current code, generated surfaces, framework wrappers, shared helpers, vendored dependency behavior when delegated, docs, tests, examples, command behavior, and comparable-tool evidence. Treat the ledger as something that can go stale: dismiss or revise proposals that are already supported, duplicate another feature, no longer fit the repository, or belong in another workflow.
- Trace the supported path through the closest existing implementation. Identify what each component already provides and what the feature still needs. For each non-obvious policy, fallback, validation, transformation, or abstraction, identify the requirement, supported use, dependency contract, or observed failure that justifies it. A fixture written to match a new rule cannot justify that rule on its own. Omit unsupported additions.
- Resolve uncertainties from existing evidence first. Ask only when an unresolved choice materially affects the audience, product direction, compatibility, dependency policy, UX/DX, test layer, validation, or intent. Treat a broad "implement feature gaps" request as permission to re-check and implement a selected ledger entry, not as permission to invent one.
- Before editing, state the selected local code/config/docs pattern, dominant relevant test harness, planned validation command, and any deviation from `AGENTS.md` or selected skills. If a deviation is needed, stop and ask before editing.
- In `Change`, cite the existing owner and describe the simplest extension, or explain why the feature needs a new owner. In `Behavior`, distinguish what the normal caller gets from any additional integration still required. Flag a material departure before approval, even if the ledger proposes it. Keep supporting detail in runtime state.
- Treat new orchestration, lifecycle, or harness machinery as a complexity trigger. Before adding extra processes, ports, config files, startup paths, lifecycle hooks, env/config indirection, harness classes, generated fixtures, or helper layers, stop and explain why the existing repository pattern cannot support the confirmed feature. If the reason is only flexibility, convenience, experimentation, or personal clarity, do not add the machinery.
- For behavior-changing features, use the same feature execution fields before editing and at completion: `Behavior`, `Coverage`, `Change`, `Refactor`, and `Validation`. Before editing, record the expected behavior, coverage plan, intended change, refactor checkpoint, and planned validation without prescribing whether tests or implementation must be written first.
- Implement only the confirmed feature with the smallest clear change that preserves existing public behavior unless the human explicitly approved a compatibility break.
- Use `$change-safety` for public interfaces, compatibility, migration, generated files, config, security-sensitive behavior, or dependencies.
- Use `$testing-standards` for test design and pair with relevant language standards for local idioms.
- Use `$doc-standards` when the feature changes public commands, APIs, examples, configuration, or documented workflows.
- Use `$change-validation` when selecting validation commands.
- At completion, report those same fields using the observed behavior, actual change, coverage, refactor assessment, validation commands, and outcomes observed. Use `Refactor: none (<reason>)` when no cleanup was needed. After validation, follow the shared completion rules for the selected source. Local batches follow the sequential re-check and stop rules.

## Ledger Format

Before interpreting, creating, or updating an entry, read `ledger.yaml` and `references/ledger-format.md`. This skill owns the scoped path, required fields, optional sections, and lifecycle; `$feature-gaps-find` uses the same contract. Use that contract for every entry.

## References

- Read `references/plan.md` before starting.
- Read `ledger.yaml` and `references/ledger-format.md` before creating, updating, or interpreting the scoped ledger.
- Read `../references/gap-workflow.md` for shared scoped-ledger and delegation gates; read `../references/gap-workflow/implementation.md` for implementation sequencing and fresh review.
- Use `$change-safety` when a proposed feature affects public contracts, compatibility, migrations, config, generated files, dependencies, deployment, security expectations, or documented operational behavior.
- Use `$testing-standards` when deciding or reviewing tests for a feature.
- Use `$doc-standards` when feature behavior needs README, docs, examples, command help, package docs, comments, or docstrings.
- Use `$naming-standards` when a feature creates or changes identifiers, commands, flags, files, test fixtures, public terminology, or documentation terms.
- Use `$change-validation` when selecting validation commands for implemented feature changes.
- Use `$feature-gaps-find` when no scoped ledger entry exists yet for this scope.
