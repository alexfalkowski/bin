# Documentation ownership and examples

## Follow the reader's path

Find the supported entry point for the task. For a reusable component, trace how a consumer installs, imports, initializes and uses the public interface. Inspect manifests, public exports, supported callers, examples and tests. Check relevant downstream consumers when available and authorized. Distinguish observed use from assumptions. Never invent consumers or infer supported use from a private call site alone.

Work through the smallest realistic example. Use actual package names, imports, flags, configuration keys and request shapes. Include prerequisites, identify placeholders and show a meaningful output or observable state change. Make the example runnable where practical. Prefer the project's executable examples when available and distinguish verified results from expected ones.

Ask the questions that affect this caller's decisions.

- What dependencies, versions or permissions are required? What happens with default settings, omitted options or empty values?
- Who creates, shares and releases resources? What can run concurrently? What persists or changes outside the call?
- How does the caller recognize errors, exceptions, timeouts, cancellation or partial success? Can they retry safely? What cleanup or recovery is required?
- What changes for existing users? Identify compatibility limits, deprecations, upgrade steps, migrations and any risk of data loss. Distinguish current support from planned work.

## Put information where readers look

| Reader's task | Authoritative location |
| --- | --- |
| Decide whether to use the project and get started | README with a minimal working path and links to more detail |
| Set up, operate, troubleshoot or migrate | User guide, runbook or migration guide with prerequisites and recovery steps |
| Invoke a command | Command help with syntax, flags, environment variables, defaults, errors and examples |
| Call an API correctly | Package docs, public comments and idiomatic examples alongside the API |
| Look up fields, wire formats or configuration | Maintained schema, `.proto` file, sample configuration or reference generated from its source |
| Understand a significant technical choice | Existing decision record or architecture documentation |

Link to the authoritative source for details. Give readers enough information at the point of use to make a safe decision before following the link. For versions, reference manifests, lockfiles or CI configuration unless the version affects an action or compatibility. When moving material, preserve usage, recovery and data-loss guidance and update incoming links.

## Connect human and agent documentation

Write human-facing docs for people first. Have agents follow the same guides and examples. Keep agent execution rules in `AGENTS.md`, skills or dedicated agent docs. Compare both sets of instructions for contradictions about supported behavior, setup or decisions. Trace each discrepancy to its owner.

Stable headings, searchable interface names and direct links from an index help people and agents find the same answer. Recommend a separate guide when audiences need different tasks or levels of detail. Link shared facts instead of maintaining parallel explanations.

Keep an existing accepted-design index focused on navigation. In the owning area file, record the approved choice, scope, requirements, alternatives, rationale, consequences and conditions for revisiting it. Link supporting evidence. Keep runner instructions and environment limits in contributor or verification docs, run results in reports and comparisons between revisions or repositories in review evidence. Routine edits need no new decision process.
