---
name: code-review
description: Use when a user asks to review a diff, branch, PR, or pending change before merging. Find evidence-backed bugs, regressions, compatibility risks, test or documentation gaps, and maintainability concerns; use $style-review for non-blocking polish and $security-audit for explicit security review.
---

# Code Review

## Operating Stance

Prioritize confirmed behavioral risk over style. Ground each finding in changed code or documentation, concrete evidence and credible impact on users, compatibility, security, maintenance or tests. Apply the shared confidence and ownership gates before accepting findings.

Use running code and executable behavior to establish current behavior; use the current request and accepted requirements to establish the intended change. Comments, GoDoc, README text, examples, and other historical prose can be stale. A mismatch between historical prose and implementation is not a code bug by itself; prove the implementation is wrong with non-prose evidence such as failing or missing behavioral coverage, a violated external standard, a schema or wire contract, runtime behavior, public API usage, or history showing an unintended code regression. If implementation and tests agree while historical prose disagrees, route the finding to documentation instead of changing code.

## Follow-up Reviews

When reviewing a revision, verify each open blocker against the current change. Use the last reviewed head and base when available to identify what changed, then focus on those changes and their effects on callers, contracts, and tests. State any evidence gap that prevents verifying an earlier blocker. Report newly discovered material defects introduced or worsened by the change. When evidence establishes when a late blocker arose, say whether it was present in the original change or introduced by a later revision. Group findings that share one correction and recommend the smallest fix that preserves required behavior.

## Steps

1. Identify the changed files or requested review scope. Include README, docs, examples, and other prose files in this inventory; do not filter the changed-file list to source-code extensions. For pending changes, include the requested staged, unstaged, and relevant untracked paths as well as any committed branch changes in scope.
2. Read `references/findings-format.md` before producing review output.
3. Before inspecting implementation details, identify the intended behavior from the current request, accepted proposal or ledger entry, or originating issue or PR. Honor current user corrections over an older specification. Trace each material requirement to changed implementation and credible validation evidence; identify missing, partial, or unrequested behavior and distinguish an intentional contract change from an accidental regression. Apply the existing evidence and finding thresholds. If requirements are unavailable or their authority is unclear, state the gap in `Open Questions` and continue the scoped review without inventing acceptance criteria.
4. Inspect behavior, tests, compatibility, security, docs, and maintenance risk before style preferences. For nontrivial changes, independently trace the changed path from a supported caller. Check whether normal use delivers the intended result. Compare it with the closest existing capability, where one exists. Could its owner meet the requirement without the new concepts, data structures or execution paths? Passing checks alone cannot establish that a departure is necessary.
5. First identify high-risk review leads, especially deletions, cross-boundary drift, silent behavior changes, changed contracts, unhandled sibling cases, and error-path changes. Then verify concrete findings instead of reviewing every line uniformly. When a change affects production operations, persisted state, deployments, migrations or shared infrastructure, use `$reliability-standards`. Trace a credible failure through the affected workflow. How would operators detect it? What state remains after partial completion? Can they safely retry, recover or roll back? Apply the usual evidence threshold to any finding.
6. Prefer precision over recall. Try to disprove each concern. Report it only when the change, evidence, supported usage, ownership and impact meet the requirements above.
7. When a candidate depends on historical prose contradicting code, first disprove the implementation with non-prose evidence. If the code, tests, helper names, commit history, or runtime behavior support the implementation, do not report a code finding; use `$doc-standards`, `$doc-gaps-audit`, or `$doc-gaps-fix` for the stale prose.
8. You MUST apply `$doc-standards` to every changed documentation surface, including READMEs, examples, command and configuration docs, public API comments and docstrings. Even when the diff contains no prose, inspect existing documentation directly affected by the behavior change. For a stale instruction, cite both the change that made it stale and the affected passage. A broader documentation audit requires an explicit request.
9. Pair with relevant language standards (`$go-standards`, `$javascript-standards`, `$ruby-standards`, `$shell-standards`) when reviewing language-specific code, APIs, docs, tests, or tooling behavior. Pair with `$naming-standards` when names create concrete ambiguity, misuse risk, public contract confusion, inconsistent vocabulary, or maintenance cost. Treat idiomatic style concerns as findings only when they create concrete readability, maintenance, correctness, compatibility, or public API risk; use `$style-review` instead for non-blocking polish when the user asks for style nits or a readability pass.
10. Use `$testing-standards` when judging whether tests are missing, weak, overfit to internals, hard to read, cryptic, or at the wrong layer. For a changed safeguard, trace a supported failure through the normal entry point and identify the existing assertion that would catch it. Account for nearby coverage. Treat a test gap as blocking only when the current tests could miss a failure with a material consequence.
11. Route dependency, tool, framework, and upstream-library defects to the owner of the fix before recording a local finding.
12. Treat unnecessary abstraction as a code-review finding only when it creates concrete maintenance, compatibility, correctness, or public API risk. A one-line helper or wrapper is not a finding by itself; it becomes a finding when it obscures behavior, spreads a misleading concept, freezes a bad API, duplicates an existing local abstraction, or makes future changes riskier without adding domain clarity or boundary ownership.
13. If the review scope includes security-sensitive code, configuration, dependencies, shell execution, filesystem writes/deletes, network/auth/TLS behavior, secrets/env handling, Docker helpers, or CI/security tooling, consult `$security-audit` and the smallest matching security reference; keep this skill's findings format.
14. Verify claims against concrete file and line references whenever possible.
15. Surface material architectural departures and their consequences even when checks pass. Report concrete risks under `Findings`, unresolved choices under `Open Questions` and justified departures in `Summary`. For standalone output, use `references/findings-format.md`. When embedded, preserve these decisions, findings, open questions, testing gaps and summary facts in the caller's format.

## References

- Read `references/findings-format.md` for review priorities, output format, and what to say when no issues are found.
- Use `$reliability-standards` for operational failure and recovery risks.
- Use `$doc-standards` for documentation quality, stale-doc, public API comment, README, example, command, and configuration documentation judgment.
- Use relevant language standards for idiomatic code, API, docs, test, and tooling conventions.
- Use `$style-review` for non-blocking style, readability, consistency, idiom, or cleanup suggestions that do not rise to code-review findings.
