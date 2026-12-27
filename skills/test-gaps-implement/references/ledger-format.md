# Ledger Format

Follow [Writing Entries](../../references/gap-workflow.md#writing-entries). Use all four sections. Replace the sample rows with concrete scenarios for this entry. Omit optional details that add no information.

````markdown
# Tests

## <ID>-1: Behavior and gap in coverage

**Summary.** Name the caller-facing behavior and the regression the coverage should detect.

| Field | Value |
| --- | --- |
| Status | Confirmed \| In progress \| Rejected |
| Type | Test Gap |
| Severity | Critical \| High \| Medium \| Low |
| Confidence | Evidence-backed percentage and one-line reason. |
| Scope | path/to/file-or-folder |

### Problem

Describe what the existing test layer exercises and how a regression could escape detection or a valid change could cause a false failure.

**Evidence**

- **Observed.** Identify the missing assertion, misleading pass, flaky result or mismatch between the harness and the supported workflow.
- **Reproduction.** Smallest supported command, scenario, test run or caller trace that demonstrates the coverage gap.
- **Source.** `path/to/file` and the relevant test or scenario, plus evidence for the caller's contract.

### Expected Behavior

| Given | When | Then |
| --- | --- | --- |
| Supported caller state | Operation returns the contracted result | Check passes on the observable outcome |
| Same caller state | A specific regression changes that result | Check fails on the affected outcome |

**Invariants.** Identify outcomes that must remain protected across fixtures or execution conditions.

### Design

Identify the caller boundary and the narrowest established harness that exercises it. Explain why that layer can detect the regression.

**Technical changes.** Name the scenario, fixture or assertion to change and how it reaches the behavior under review.

**Constraints.** Name the product behavior, unrelated layers and harness conventions that must remain unchanged.

### Verification

Name the repository command and narrowest supported selector. Explain how to distinguish the regression signal from a setup or harness failure.
````

## Status And Lifecycle

`Status` is a lightweight hint for where the entry stands in the current conversation, not a durable record: `Confirmed` when recorded by `$test-gaps-find`, `In progress` while implementing, and `Rejected` for an entry ruled out but kept for context. For local files, remove the entry after validation and delete the ledger once every entry is resolved. For published entries, follow [GitHub ledger access](../../references/gap-workflow/github.md).

Keep optional follow-up notes separate from findings:

```markdown
## Optional Test Follow-Ups

- Optional or non-blocking note.
```
