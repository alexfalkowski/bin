# Ledger Format

Follow [Writing Entries](../../references/gap-workflow.md#writing-entries). Use all four sections. Replace the sample rows with concrete scenarios for this entry. Omit optional details that add no information.

````markdown
# Reliability

## <ID>-1: Failure trigger and service impact

**Summary.** Name the failure and how the service should contain it.

| Field | Value |
| --- | --- |
| Status | Confirmed \| In progress \| Rejected |
| Type | Reliability Gap |
| Severity | Critical \| High \| Medium \| Low |
| Confidence | Evidence-backed percentage and one-line reason. |
| Scope | path/to/file-or-folder |

### Problem

Explain the operational trigger, missing control, blast radius and effect on users, operators, data or a service objective.

**Evidence**

- **Observed.** Give the failure, trace, configuration behavior or calculation that demonstrates exposure.
- **Reproduction.** Smallest supported trigger, workflow, configuration path or operational scenario that demonstrates the risk.
- **Source.** `path/to/file` and the relevant service, symbol, setting, metric or alert.

### Expected Behavior

| Given | When | Then |
| --- | --- | --- |
| Normal operating state | Fault occurs | Bounded impact and observable failure signal |
| Degraded state | Recovery condition occurs | Restored service or required operator action |

**Invariants.** Name guarantees that survive the fault and recovery. Use measurable limits only when supported by evidence.

### Design

Trace the failure across affected components. Identify where the system can contain it and why that component owns the control.

**Technical changes.** Name the code or configuration to change, how the control works and how operators observe its effect.

**Constraints.** Identify existing defaults, service objectives and operator workflows to preserve, plus any rollout or operational cost.

### Verification

Specify the supported fault and recovery checks, the signals to observe and how to confirm the guarantees throughout.
````

## Example Of A Recovery Path

For a service that supports live reloads, the shared precondition is that configuration A is active. These illustrative scenarios describe what a caller can observe.

| Given | When | Then |
| --- | --- | --- |
| Valid replacement B | Operator reloads | New requests use B |
| Invalid replacement B | Operator reloads | Reload reports an error and new requests still use A |
| A reload in progress | A request arrives | It uses one complete, validated configuration |

The design puts publication in the configuration manager. Load and validate the candidate before swapping it into use under the existing lock.

```mermaid
flowchart LR
    A[Load candidate] --> B{Loaded?}
    B -->|Yes| C{Valid?}
    B -->|No| D[Keep A and return error]
    C -->|No| D
    C -->|Yes| E[Publish B]
```

To verify the transition, use distinguishable responses for A and B. Check the reload result and responses before, during and after each attempt.

## Status And Lifecycle

`Status` is a lightweight hint for where the entry stands in the current conversation, not a durable record: `Confirmed` when recorded by `$reliability-gaps-find`, `In progress` while implementing, and `Rejected` for an entry ruled out but kept for context. For local files, remove the entry after validation and delete the ledger once every entry is resolved. For published entries, follow [GitHub ledger access](../../references/gap-workflow/github.md).

Keep optional follow-up notes separate from findings:

```markdown
## Optional Reliability Follow-Ups

- Optional or non-blocking note.
```
