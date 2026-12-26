# Ledger Format

Follow [Writing Entries](../../references/gap-workflow.md#writing-entries). Use all four sections. Replace the sample rows with concrete scenarios for this entry. Omit optional details that add no information.

````markdown
# Projects

## <ID>-1: Short concrete title

| Field | Value |
| --- | --- |
| Status | Confirmed \| In progress \| Rejected |
| Type | Project Gap |
| Priority | High \| Medium \| Low |
| Confidence | Evidence-backed percentage and one-line reason. |
| Scope | path/to/file-or-folder |
| Audience | Developer \| Maintainer \| Operator \| Package consumer \| Service author |
| Implementation home | current repo \| shared bin \| external repo \| mixed |
| Project surface | Make target \| CI job \| script \| setup flow \| validation flow \| release flow \| command discovery \| shared ./bin wiring. |

**Summary.** Name the workflow improvement and who benefits.

### Problem

Describe where the current setup, build, validation or release workflow
falls short and the recurring cost to developers, maintainers or CI.

**Evidence**

- **Observed.** Give the actual command behavior, CI result, missing surface
  or workflow friction.
- **Reproduction.** Smallest supported maintainer, developer or CI workflow
  that demonstrates the limitation.
- **Source.** `path/to/file` and the Make target, CI job, script or heading
  that establishes the current workflow.

### Expected Behavior

| Given | When | Then |
| --- | --- | --- |
| Supported checkout and prerequisites | Developer or CI runs the workflow | Observable result or artifact |
| Relevant unmet prerequisite | Workflow starts | Actionable failure or documented skip |

**Invariants.** Identify guarantees across supported environments, including
downstream usage where applicable.

### Design

Trace the entrypoint through the affected targets, scripts or jobs. Explain
why the named implementation home owns the change.

**Technical changes.** Identify what changes at each affected step and why
it fits the existing workflow.

**Constraints.** Preserve unrelated targets, setup paths and release behavior.
Identify public interface, dependency, migration, CI runtime or maintenance
costs.

### Verification

Name the repository command, CI path or discovery check and its expected
signal. Include affected downstream workflows when applicable.
````

## Status And Lifecycle

`Status` is a lightweight hint for where the entry stands in the current conversation, not a durable record: `Confirmed` when recorded by `$project-gaps-find`, `In progress` while implementing, and `Rejected` for an entry ruled out but kept for context. For local files, remove the entry after validation and delete the ledger once every entry is resolved. For published entries, follow [GitHub ledger access](../../references/gap-workflow/github.md).

Keep optional follow-up notes separate from proposals:

```markdown
## Routed Project Follow-Ups

- Owning home: shared bin|external repo|mixed
  Evidence: Local evidence that exposed the gap.
  Ownership reason: Why the fix belongs outside the current scope.
  Follow-up scope: The repository, package, or shared tooling scope where the
  project-gaps-find run or implementation belongs.

## Optional Project Follow-Ups

- Optional or non-blocking idea.
```

## Priority And Confidence

Use confidence as the active actionability gate: record only proposals at or above the active threshold. The active threshold is the explicit confidence target in the current request when provided; otherwise use 90% (or 95% for high-risk acceptance). Below the active threshold, gather more evidence or discard the candidate. Confidence means the inspected evidence supports that the project workflow is repository-owned, not already supported, valuable to the named audience, and implementable without violating local patterns. If an explicit target lowers the default, state the reduced assurance and residual risks.

Do not assign confidence at or above the active threshold to a reusable-library or shared-tooling proposal whose support is limited to package-local possibility, synthetic fakes, manual construction, or unsupported downstream usage. Inspect supported usage evidence first.

Assign priority by workflow value and fit, not implementation ease:

- `High`: Improves a primary build, CI, release, validation, setup, or shared repository workflow, or removes recurring maintainer/developer friction.
- `Medium`: Improves a real secondary project workflow with clear fit and manageable maintenance cost.
- `Low`: Useful but narrow project workflow improvement with limited audience, limited urgency, or meaningful tradeoffs that still fit the repository.

Do not use `Low` for vague ideas. Low-priority proposals still need concrete evidence, audience, fit, and a plausible implementation path.
