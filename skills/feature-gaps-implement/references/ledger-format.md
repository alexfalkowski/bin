# Ledger Format

Follow [Writing Entries](../../references/gap-workflow.md#writing-entries). Use all four sections. Replace the sample rows with concrete scenarios for this entry. Omit optional details that add no information.

For proposed Go packages, follow the [Go naming conventions](../../go-standards/references/conventions.md#imports-and-naming) consistently across paths, code sketches, and validation commands. Continue resolving ledger filenames from `ledger.yaml`.

````markdown
# Features

## <ID>-1: User workflow and missing capability

**Summary.** State the new outcome the audience gains.

| Field | Value |
| --- | --- |
| Status | Confirmed \| In progress \| Rejected |
| Type | Feature Gap |
| Priority | High \| Medium \| Low |
| Confidence | Evidence-backed percentage and one-line reason. |
| Scope | path/to/file-or-folder |
| Audience | User \| Developer \| Maintainer \| Operator \| Package consumer \| Service author |
| Product surface | Public command \| API \| library behavior \| service/operator behavior \| package-consumer workflow \| integration \| template \| extension point. |

### Problem

Describe the recurring workflow, which parts existing capabilities cover and what the audience still cannot accomplish. Explain the value of closing that gap.

**Evidence**

- **Observed.** Show the limitation after accounting for existing surfaces, delegated behavior and defaults.
- **Reproduction.** Smallest supported user, developer, operator, service author or package consumer workflow that demonstrates the limitation.
- **Source.** `path/to/file` and the command, API, example, symbol or heading that establishes the current capability and its limits.

### Expected Behavior

| Given | When | Then |
| --- | --- | --- |
| Audience and prerequisites | User invokes the proposed capability | Previously blocked workflow completes |
| Relevant limit or invalid input | User attempts the action | Observable boundary or failure outcome |

**Invariants.** Name guarantees shared by existing and new workflows.

### Design

Show how the proposed surface connects to existing components and which component owns the new behavior.

**Technical changes.** Name the affected interfaces and responsibilities. Explain why this is the smallest useful capability that fits local patterns.

**Constraints.** Bound the feature, identify defaults and APIs to preserve and explain any dependency, migration or maintenance cost.

### Verification

Name the supported workflow or repository checks that demonstrate the new outcome, boundary behavior and continued support for existing callers.
````

## Status And Lifecycle

`Status` is a lightweight hint for where the entry stands in the current conversation, not a durable record: `Confirmed` when recorded by `$feature-gaps-find`, `In progress` while implementing, and `Rejected` for an entry ruled out but kept for context. For local files, remove the entry after validation and delete the ledger once every entry is resolved. For published entries, follow [GitHub ledger access](../../references/gap-workflow/github.md).

Keep optional follow-up notes separate from proposals:

```markdown
## Optional Feature Follow-Ups

- Optional or non-blocking idea.
```

## Priority And Confidence

Use confidence as the active actionability gate: record only proposals at or above the active threshold. The active threshold is the explicit confidence target in the current request when provided; otherwise use 90% (or 95% for high-risk acceptance). Below the active threshold, gather more evidence or discard the candidate. Confidence means the inspected evidence supports that the feature is repository-owned, not already supported, valuable to the named audience, and implementable without violating local patterns. If an explicit target lowers the default, state the reduced assurance and residual risks.

Do not assign confidence at or above the active threshold to a missing-feature proposal when the current behavior may be provided by an included framework, shared helper, generated surface, vendored dependency, or default configuration that has not been inspected. Keep the candidate below threshold, gather that evidence, or discard it.

Do not assign confidence at or above the active threshold to a reusable-library or shared-tooling proposal whose support is limited to package-local possibility, synthetic fakes, manual construction, or unsupported downstream usage. Inspect supported usage evidence first.

Do not add a separate percentage for idea quality, strength, value, impact, or priority. Use `Priority` to express the strength of the audience benefit and use `Confidence` only for evidence-backed actionability.

Assign priority by user value and fit, not implementation ease:

- `High`: Improves a primary workflow, unlocks a documented use case, removes recurring maintainer/developer friction, or aligns strongly with comparable mature tools while fitting the repository's existing direction.
- `Medium`: Improves a real secondary workflow or extension point with clear fit and manageable maintenance cost.
- `Low`: Useful but narrow improvement with limited audience, limited urgency, or meaningful tradeoffs that still fit the repository.

Do not use `Low` for vague ideas. Reject vague-benefit candidates instead. Low-priority proposals still need concrete benefit, evidence, audience, fit, and a plausible implementation path.
