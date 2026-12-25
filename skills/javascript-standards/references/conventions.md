# JavaScript Conventions

## Language and Style

- Always use curly braces and multiline blocks for conditionals and loops, even for a single statement.
- Prefer `const`. Use `let` for reassignment and avoid `var`.
- Prefer strict equality (`===` and `!==`). Make conversions explicit when comparing form values with numbers or booleans.
- Use descriptive `camelCase` names for variables and functions and `PascalCase` for classes.
- Prefer early returns to deep nesting. Avoid nested ternaries and expressions that hide control flow or side effects.
- Use modern language features supported by the target environment.

## Values and Defaults

- Use destructuring when it makes the fields in use clear. Prefer direct property access when deep nesting or repeated renaming obscures the source.
- Use default parameters when an omitted or `undefined` argument should get a default. Handle `null` explicitly when it has a distinct meaning.
- Use optional chaining (`?.`) when absence is expected. Keep missing required data visible so callers can handle the error.
- Use nullish coalescing (`??`) when only `null` and `undefined` need a fallback. For example, `settings?.volume ?? 50` preserves a volume of `0`. Use `||` for defaults only when every falsy value should trigger the fallback.

## Collections and Iteration

- Choose array methods by intent. Use `map` to transform values, `filter` to retain matches, `find` for the first match, and `some` or `every` for boolean checks. For example, use `orders.some(order => order.overdue)` to check whether any order is overdue.
- Prefer `for...of` when side effects, early exits, or sequential `await` make the control flow clearer. Use `reduce` when the accumulation is easy to follow. Avoid using `map` solely for side effects.
- Use plain objects for records with known fields, `Map` for dynamic key-value lookups or object keys, and `Set` for uniqueness or repeated membership checks.
- Respect ownership when mutating collections. For example, use `toSorted()` where supported if callers depend on the original array order.

## Functions

- Give each function one clear responsibility. Prefer named functions for meaningful operations and arrow functions for short callbacks.
- Keep calls easy to read. Use an options object when positional arguments would be ambiguous, especially adjacent booleans.
- Pass functions when they represent behavior, deferred work or access to changing state. Avoid passing long sequences of positional callbacks. Group related callbacks in an options object when their purpose would otherwise be unclear.
- Prefer pure functions for calculations and data transformations so they can run independently of the DOM.

## Modules and Organization

- Use ES modules with explicit imports and exports. Group related behavior by responsibility and keep implementation details private to the module. Check how callers load an existing script before changing its module format.
- Avoid global variables, global namespaces, circular dependencies, and catch-all utility modules.
- Prefer composition over inheritance. Use a class when it simplifies managing state and the operations on that state.

## Public exports and examples

Apply `$doc-standards` to the supported module or browser entry point. Check the package exports, script loading and runtime before showing a named import, default import or other supported form. Use a public path and show the result a consumer can observe.

Explain relevant option defaults, mutation, events and cleanup. For a promise, show how a caller awaits the result and handles rejection. Distinguish synchronous throws from rejections and explain what completion means. For example, [`fetch()`](https://developer.mozilla.org/en-US/docs/Web/API/Fetch_API/Using_Fetch) can fulfill with an HTTP error response. Show how to check `response.ok` before using the body when the caller handles HTTP errors. Describe cancellation, overlapping calls and listener removal where supported.

Use JSDoc when local tooling or conventions call for it or it clarifies a public contract. Document meaningful options and [return values](https://jsdoc.app/tags-returns), including the value a promise delivers. Avoid repeating types already available to callers.

## DOM Manipulation

- Keep event handling, data transformation, and rendering distinct. Keep substantial calculations out of DOM updates.
- For substantial operations, read values from the DOM, calculate using plain JavaScript data, and render the result. Keep simple interactions straightforward without introducing unnecessary layers.
- Prefer native DOM APIs. Set `textContent` for plain text.
- Prefer `addEventListener` for event registration. For dynamic content, consider delegating bubbling events to a stable ancestor when that simplifies setup.
- Reuse DOM references while they remain valid. Avoid repeated queries and unnecessary layout work, such as alternating layout reads and writes in a loop.

## State and Lifecycle

- Keep state close to its owner. Use module scope or closures to keep it private and avoid unnecessary shared mutable state.
- Make setup and cleanup explicit where needed. When an owner is removed, clear its timers, disconnect observers, and remove its event listeners.
- When markup is replaced, refresh affected references and ensure the new controls work without registering duplicate listeners.

## Asynchronous Code

- Prefer `async` and `await` for straightforward operations. Avoid deeply nested callbacks. Run independent operations concurrently when safe.
- Handle failures and promise rejections explicitly, including failures in asynchronous event handlers.
- Event dispatch can finish while an async handler is suspended. Before the first `await`, call `event.preventDefault()` if needed and save `event.currentTarget` if you need the element later.
- Cancel obsolete work where practical and guard against stale responses. For example, an earlier search must never overwrite results for a newer query.

## Browser Behavior

- Prefer progressive enhancement, semantic HTML, and native controls that meet the requirements. Preserve accessible names, focus, and keyboard navigation.
- Respect localization and browser preferences such as reduced motion. Keep browser-specific behavior separate from reusable calculations.

## Testing and Validation

- Test observable behavior through the repository's existing harness. Keep calculations independently testable without exposing private functions.
- Verify changed interactions in a browser. Exercise the relevant keyboard, failure, or DOM replacement paths as well as the normal flow.
- Use the project's formatter and linter to automate mechanical rules. In projects using the shared HTTP or gRPC Make fragments, `make js-lint` runs Oxlint with the project's configuration. Report a missing-tool skip as a validation gap.

## Simplicity

Apply KISS, YAGNI, and DRY pragmatically. Prefer the simplest code a reader can understand quickly. Extract shared behavior when it captures a common rule. Avoid speculative abstractions, unnecessary wrappers, arbitrary function-length or parameter-count limits, and patterns borrowed solely for consistency with another language. Explain the concrete problem each added layer solves.

## Reference Guides

Project conventions and these standards take precedence. Where they leave a choice open, consult the relevant advisory sources in this order.

1. Use [MDN's JavaScript guidelines](https://developer.mozilla.org/en-US/docs/MDN/Writing_guidelines/Code_style_guide/JavaScript) for everyday conventions and MDN's guides to [modules](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide/Modules), [closures](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide/Closures), and [events](https://developer.mozilla.org/en-US/docs/Learn_web_development/Core/Scripting/Events) for language and browser behavior.
2. Consult the [Airbnb JavaScript Style Guide](https://github.com/airbnb/javascript) for destructuring, functions, and collection idioms. Keep the guidance above on `for...of` and avoid assuming Babel or polyfills are available.
3. Use [GitHub's browser rules](https://github.com/github/eslint-plugin-github) for DOM and event handling, especially the timing of [`currentTarget`](https://github.com/github/eslint-plugin-github/blob/main/docs/rules/async-currenttarget.md) and [`preventDefault()`](https://github.com/github/eslint-plugin-github/blob/main/docs/rules/async-preventdefault.md).
4. Consult the [Google JavaScript Style Guide](https://google.github.io/styleguide/jsguide.html) for readability and organization. Google no longer updates this guide.
5. Check [Oxlint](https://oxc.rs/docs/guide/usage/linter) for automated enforcement of the project's configured rules.
