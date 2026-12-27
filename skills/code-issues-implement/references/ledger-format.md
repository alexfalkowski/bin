# Ledger Format

Follow [Writing Entries](../../references/gap-workflow.md#writing-entries). Use all four sections. Replace the sample rows with concrete scenarios for this entry. Omit optional details that add no information.

````markdown
# Issues

## <ID>-1: Operation and observed failure

**Summary.** Name the caller and the outcome the fix restores.

| Field | Value |
| --- | --- |
| Status | Confirmed \| In progress \| Rejected |
| Type | Code Issue |
| Severity | Critical \| High \| Medium \| Low |
| Confidence | Evidence-backed percentage and one-line reason. |
| Scope | path/to/file-or-folder |

### Problem

Describe the supported operation, the contract it violates and the consequence for the caller.

**Evidence**

- **Observed.** Give the specific wrong result, error or side effect.
- **Reproduction.** Smallest supported command, test, API call or code path that exposes the defect.
- **Source.** `path/to/file` and the symbol or target responsible. Identify the evidence for the intended contract.

### Expected Behavior

| Given | When | Then |
| --- | --- | --- |
| Caller state and input | Supported operation | Observable result and resulting state |
| Relevant boundary or failure | Same operation | Error and permitted side effects |

**Invariants.** State what must hold for every call, including on failure.

### Design

Identify the cause and the component responsible for the result. Trace the affected path from caller to owner.

**Technical changes.** Name the symbols to change, the smallest correction and why it fits the existing pattern.

**Constraints.** Preserve unaffected callers, defaults and compatibility boundaries.

### Verification

Name the focused repository check or scenario that distinguishes the fix from the reproduced failure and confirms unaffected behavior.
````

## Status And Lifecycle

`Status` is a lightweight hint for where the entry stands in the current conversation, not a durable record:

- `Confirmed`: recorded by `$code-issues-find` and ready for re-check.
- `In progress`: the fix is being implemented.
- `Rejected`: ruled out but kept for context.

For local files, remove the entry after validation and delete the ledger once every entry is resolved. For published entries, follow [GitHub ledger access](../../references/gap-workflow/github.md).

Keep optional follow-up notes separate from findings:

```markdown
## Optional Issue Follow-Ups

- Optional or non-blocking note.
```
