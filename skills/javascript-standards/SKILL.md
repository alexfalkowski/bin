---
name: javascript-standards
description: Use when writing, reviewing, refactoring, documenting, testing, or linting JavaScript. Apply idiomatic vanilla JavaScript conventions for functions, collections, ES modules, DOM updates, events, state, asynchronous work, and accessible browser interactions.
---

# JavaScript Standards

## Steps

1. Check nearby code, the supported browsers or runtime, and how the project
   loads scripts. Preserve existing integration points and local conventions.
2. Read `references/conventions.md` before writing or reviewing JavaScript.
   Choose built-in operations that express the intent clearly. Check how the
   code handles missing values, valid falsy values, and mutation. Apply the
   browser guidance when the code interacts with a page.
3. Prefer modern, idiomatic vanilla JavaScript and native browser APIs. Introduce
   a framework or dependency only when it solves a demonstrated problem and
   significantly simplifies the implementation. Use `$change-safety` to assess
   the tradeoffs and any changes to support requirements.
4. Pair with `$naming-standards` for names and `$doc-standards` for documented
   behavior and examples.
5. Use `$testing-standards` to identify the caller and established harness before
   choosing tests. Use `$change-validation` to select the narrowest supported
   checks and verify changed interactions in a browser.

## References

- Read `references/conventions.md` for JavaScript idioms, browser behavior,
  and validation. Follow its reference order when consulting MDN, Airbnb,
  GitHub, Google, or Oxlint.
