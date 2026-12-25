# Ruby Conventions

Use this reference when working in Ruby repositories.

## User-Facing APIs

- Before adding or changing documented Ruby modules, classes, methods, commands, tasks, DSL entrypoints, or examples, sketch the intended Ruby call site or command invocation first. Use that caller shape to decide public names, ownership, lifecycle, and documentation before writing tests or implementation.
- Keep user-facing or documented Ruby modules, classes, and methods consistent with the repository's existing Ruby style and API shape.
- Prefer straightforward Ruby over clever metaprogramming unless the repository already uses that pattern or the task clearly requires it.
- Avoid monkey patches unless the repository explicitly relies on them.
- Keep implementation contracts as simple as the supported path allows. Do not add defensive state, nil guards, idempotency guards, synchronization, rescue paths, coercions, or fallback behavior only because a caller could misuse an API or an impossible state is imaginable. Add that defensiveness only when a supported command/task path, documented public contract, observed bug, concurrency boundary, security boundary, or realistic external input can trigger it. Otherwise make the narrower contract explicit in code or RDoc and let misuse fail plainly.

## Abstractions And Helpers

- Keep code direct until an abstraction earns its name. Do not extract a method, class, module, wrapper, concern, mixin, or block helper only because a statement can be moved behind a name.
- A one-line helper is useful only when it explains a real domain concept, centralizes a supported boundary, preserves compatibility, hides non-obvious exception/lifecycle semantics, removes repeated tricky logic, or matches an established local pattern. Otherwise keep the call inline.
- Do not add modules, mixins, service objects, callbacks, DSL layers, option objects, or wrapper methods for speculative flexibility. Add them when a current caller, executable harness, external boundary, or repository pattern needs the extra shape.
- During refactor passes, inline helpers that merely restate their only call, especially when the helper name is no clearer than the wrapped expression.

## Documentation

Use `$doc-standards` for RDoc and examples. Introduce a public module or class by explaining what it does and when to use it. Put [method documentation](https://docs.ruby-lang.org/en/3.0/method_documentation_rdoc.html) next to the method. Lead with its purpose, then explain relevant keyword defaults, return values, mutation, exceptions and corner cases. Link related methods, aliases and delegates to the canonical API.

For a gem, show the supported `require` path. Use the receiver or domain-specific language that callers actually use. If the method accepts a block, show what it yields, how the block affects the result, who releases resources and what happens without a block when relevant. Distinguish a normal `nil` result from a failure that raises.

For non-trivial APIs, include examples where the project's documentation or harness supports them. Follow local RDoc markup for code and expected results, such as indented Ruby with `# =>` for a return value. Check examples against existing specs or features where available. Keep first use in the README and link to the reusable contract in RDoc.

## Testing

- Follow `$testing-standards` for cross-language test design, coverage, fixtures, determinism, and test-layer decisions.
- Infer the project type from the majority relevant existing tests and CI before recommending or adding tests. Ruby libraries commonly use unit and integration tests such as RSpec, while services in this ecosystem commonly use Cucumber feature flows, but repository-local patterns take precedence.
- Do not create Ruby tests solely because the production code is Ruby. If the majority relevant coverage uses another language or harness, update that harness unless the changed surface is specifically a Ruby API contract.
- Match the repository's established Ruby test, feature, helper, assertion, and naming idioms.
- Reuse Cucumber behavior through plain Ruby helpers, fixture builders, or existing World modules. For new or refactored steps, avoid dispatch by step wording. Keep setup, actions, and expected outcomes visible in the steps. Put custom matching in the established assertion layer and preserve the suite's require and World registration conventions.
- In each Ruby step-definition file, group all top-level `Given` definitions first, followed by `When`, then `Then`. Preserve the relative order within each group and keep each definition's contents unchanged. Preserve Gherkin scenarios and their step order.
- When changing RSpec tests, scan changed boolean and numeric expectations such as `be(true)`, `be(false)`, `eq(...)`, comparison matchers, and count/status expectations. Repeated or scenario-sensitive expectations should have descriptive example names, contexts, or failure messages unless the surrounding example already makes the behavior obvious.

## External Style References

- When this repository does not state a more specific convention, use the RuboCop Ruby Style Guide and the Shopify Ruby Style Guide as advisory references.
- Repository-local conventions take precedence over external style guides.

## Conventions

- Keep method signatures, return shapes, exceptions, and side effects aligned with the repository's existing Ruby conventions.
- Prefer explicit objects and methods over clever DSLs or implicit behavior unless the repository already uses that style.
- When changing a documented command or task interface, update the corresponding docs and examples in the repo's established locations.
- Use `$naming-standards` for concept clarity, vocabulary consistency, abstraction level, public terminology, and rename safety. Use this reference for Ruby-specific module, class, method, predicate, bang-method, constant, and test idioms.
- Match the repository's established naming, error-handling, and test idioms instead of imposing a global Ruby style.
