# Code comments and docstrings

## Public documentation

Read the package or API documentation as a caller would see it, including generated summaries. For each supported declaration in scope, check the [caller's questions](standards.md#follow-the-readers-path). Explain the purpose and the behavior a reader cannot safely infer. A comment that repeats the name or signature can still leave a caller guessing whether to close a resource.

Follow the owning language's conventions for placement, markup, examples and required comments. Keep required comments concise and useful. Avoid adding comments solely to translate declarations into prose.

For aliases, re-exports, delegated methods, thin wrappers and compatibility shims, identify the canonical API and link to its documentation where practical. Explain any differences in defaults, errors, ownership or support. Give a reason for the wrapper only when verified. Avoid copying upstream documentation.

## Maintenance comments

Explain an invariant, tradeoff or surprising constraint when a future maintainer could otherwise break it. For workarounds, name the failure and link to the issue, affected version or upstream rule when available. Cite the original source of adapted code, algorithms, formulas and protocol rules when it explains the implementation.

Use the local TODO or FIXME convention for incomplete work. State what remains and when the note can be removed. Include an owner or issue when expected.

Remove stale or misleading narration within the authorized scope. If the difficulty comes from confusing code or naming, flag the underlying problem through the appropriate review or `$code-issues-find` workflow when supported by evidence. A speculative explanation can mislead the next maintainer.

See [Best practices for writing code comments](https://stackoverflow.blog/2021/12/23/best-practices-for-writing-code-comments/) for further examples.
