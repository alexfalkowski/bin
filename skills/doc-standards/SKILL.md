---
name: doc-standards
description: Use when writing or reviewing READMEs, guides, command help, configuration, examples, API docs, docstrings or code comments, or when behavior changes could affect existing documentation. Check accuracy, plain language, accessibility and successful use. Apply the same criteria in $code-review, $review-pr, $doc-gaps-audit and $doc-gaps-fix.
---

# Documentation Standards

Help people decide whether the software fits their needs. They should be able to use, integrate, operate and maintain it without studying private implementation details.

## Scope

Follow the caller's scope, evidence, confidence, delegation, approval and reporting rules. These standards grant no extra authority to edit.

- In `$code-review` and `$review-pr`, inspect changed documentation and existing docs directly affected by changed behavior, even when the diff contains no prose. Trace the effect to the relevant help, examples, comments or guides. Keep unrelated gaps out of the review.
- In `$doc-gaps-audit` and `$doc-gaps-fix`, apply the same criteria recursively within the requested scope. An audit records confirmed gaps without editing documentation. The fix workflow handles authorized corrections and unresolved entries.
- For direct requests, work on the named surface. Clarify ambiguous scope before a broad audit if it would materially affect cost or edit size.

## Adequacy gate

1. Identify the public surface, intended reader and task. Consider new and returning users, downstream consumers, operators, contributors and maintainers where their needs differ.
2. Start where that reader would look. Follow the existing navigation to the authoritative location. Identify the smallest successful example or command and the non-obvious contract the reader needs before acting.
3. Verify the path against supported behavior. Apply [documentation ownership and examples](references/standards.md) and [plain language and accessibility](references/plain-language.md) when writing and reviewing. Check whether the reader can find, understand and use the information in time.
4. Walk through the task from the docs alone. Run examples only when authorized. Check the expected result and relevant failure or recovery path. If a step depends on hidden knowledge, investigate the gap. Length, comment counts and passing lint cannot establish adequacy.

If prose conflicts with behavior, check current code, schemas, tests, generated contracts, runtime evidence and applicable standards. Require non-prose evidence before concluding that implementation is wrong. If the behavior is correct, identify the stale passage and its authoritative replacement. Flag uncertainty when evidence is insufficient.

## Findings

Reproduce the difficulty from a supported starting point. Cite the specific passage or failed lookup, identify the reader and task, explain the misunderstanding or obstacle and its practical consequence, and give the smallest useful correction at the authoritative location. Check whether existing guidance already resolves the problem where the reader needs it.

- **Material defect** — Report obstacles that materially affect comprehension, discovery, accessibility or successful use, even if every statement is true. A warning after the command that deletes data can arrive too late. Move it before the command.
- **Non-blocking improvement** — A diagram might save readers time even when the steps are clear. Recommend it separately when the task allows suggestions. It does not justify a defect or ledger entry on its own.
- **Preference** — Omit harmless differences in wording, wrapping, heading order or formatting and other optional polish.

Route proven implementation, compatibility, public contract or security defects through `$code-review`, `$code-issues-find` or `$security-audit` as appropriate. Use `$testing-standards` or `$test-gaps-find` for missing coverage. Keep those issues separate from documentation gaps.

## References

- Use the [README standard](references/readme.md) for orientation and first use.
- Use the [comment standard](references/comments.md) for code comments and docstrings. Pair with `$go-standards`, `$ruby-standards`, `$javascript-standards`, `$shell-standards` or `$api-standards` for the relevant public contracts and examples.
- Use `$naming-standards` for ambiguous or inconsistent terminology and `$change-safety` for changes to contracts, support, compatibility, migrations, security or operations.
- Use `$change-validation` to select repository checks for docs, generated references, help and examples. Use `$testing-standards` before proposing or changing tests.
