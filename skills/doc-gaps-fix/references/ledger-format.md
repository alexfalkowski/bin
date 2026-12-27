# Candidate And Ledger Format

Use this format for review candidates and unresolved or audit-only entries. Follow [Writing Entries](../../references/gap-workflow.md#writing-entries). Use all four sections. Adapt the sample rules to the reader's task and omit those that do not apply.

````markdown
# Docs

## <ID>-1: Reader task and missing or misleading guidance

**Summary.** State what the reader should be able to do.

| Field | Value |
| --- | --- |
| Status | Confirmed \| In progress \| Rejected |
| Type | Doc Gap |
| Severity | Critical \| High \| Medium \| Low |
| Confidence | Evidence-backed percentage and one-line reason. |
| Scope | path/to/file-or-folder |
| Public surface | Command \| API \| package \| service \| configuration \| example \| file format \| operator behavior. |
| Audience | Service author \| Operator \| Package consumer \| Maintainer |
| User action at risk | Concrete action or decision the reader cannot safely complete from current docs. |

### Problem

Explain what the reader can determine today, what is missing, misleading or misplaced and the concrete risk of acting on that information.

**Evidence**

- **Observed.** Quote the relevant guidance or identify what a lookup misses and how that differs from supported behavior.
- **Reproduction.** Smallest reader action, command or API lookup, example attempt or comparison that reveals the gap.
- **Source.** `path/to/file` and the heading, example or public symbol, plus the authoritative source for the actual behavior.

### Expected Behavior

- **Reader task.** State what the reader can do from their starting point, which prerequisites they need and how they recognize success.
- **Limit or recovery.** Explain how the reader recognizes a limitation and what they can do next.
- **What stays true.** Identify facts that must agree across the affected guides, examples and interfaces.

### Design

Name the authoritative documentation location and explain how the audience reaches it.

**Technical changes.** Specify which heading, example, help text or public comment to change and the smallest successful usage path to document. Follow the existing documentation style.

**Constraints.** Preserve supported behavior and avoid duplicating guidance owned elsewhere.

### Verification

Trace the reader action from the revised surface. Name applicable repository checks and how to verify that commands or examples work as written.
````

## Status And Lifecycle

`Status` is a lightweight hint for where the entry stands in the current conversation, not a durable record: `Confirmed` when recorded by `$doc-gaps-audit`, `In progress` while implementing, and `Rejected` for an entry ruled out but kept for context. For local files, remove the entry after validation and delete the ledger once every entry is resolved. For published entries, follow [GitHub ledger access](../../references/gap-workflow/github.md).

Keep optional follow-up notes separate from findings:

```markdown
## Optional Doc Follow-Ups

- Optional or non-blocking note.
```
