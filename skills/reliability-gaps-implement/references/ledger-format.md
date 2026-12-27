# Ledger Format

Follow [Writing Entries](../../references/gap-workflow.md#writing-entries). Use all four sections. Adapt the sample rules to the failure and omit those that do not apply.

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

- **Failure.** Describe the trigger, the limit on its impact and how users or operators recognize the fault. Use measurable limits only when supported by evidence.
- **Recovery.** State what restores service, what operators need to do and how they can tell that service has recovered.
- **What stays true.** Name the guarantees that hold throughout the fault and recovery.

### Design

Trace the failure across affected components. Identify where the system can contain it and why that component owns the control.

**Technical changes.** Name the code or configuration to change, how the control works and how operators observe its effect.

**Constraints.** Identify existing defaults, service objectives and operator workflows to preserve, plus any rollout or operational cost.

### Verification

Specify the supported fault and recovery checks, the signals to observe and how to confirm the guarantees throughout.
````

## Example Of A Recovery Path

### Expected Behavior

Operators can reload configuration while the service handles requests.

- **Successful reload.** After a valid reload, new requests use the replacement configuration.
- **Failed reload.** If the replacement is invalid, the operator sees an error and new requests continue using the last valid configuration.
- **Concurrent requests.** Each request uses one complete, validated configuration, even during a reload.

**Example.** The service starts with configuration A. An operator loads B successfully, then tries to load an invalid C. The service reports an error and continues serving requests with B.

### Design

The configuration manager loads and validates the replacement before activating it under the existing lock.

```mermaid
flowchart LR
    load[Load replacement] --> loaded{Loaded?}
    loaded -->|Yes| valid{Valid?}
    loaded -->|No| keep[Keep current configuration and report error]
    valid -->|No| keep
    valid -->|Yes| activate[Activate replacement]
```

### Verification

Choose two settings that change together and are visible in the same response. Check that requests switch from A to B, then confirm that rejecting C reports an error and leaves B active. Starting with B alone would miss a service that always reverts to its startup configuration.

Check requests during each reload separately. During the switch to B, each response must show both settings from A or both from B. While the service rejects C, both settings must come from B.

## Status And Lifecycle

`Status` is a lightweight hint for where the entry stands in the current conversation, not a durable record: `Confirmed` when recorded by `$reliability-gaps-find`, `In progress` while implementing, and `Rejected` for an entry ruled out but kept for context. For local files, remove the entry after validation and delete the ledger once every entry is resolved. For published entries, follow [GitHub ledger access](../../references/gap-workflow/github.md).

Keep optional follow-up notes separate from findings:

```markdown
## Optional Reliability Follow-Ups

- Optional or non-blocking note.
```
