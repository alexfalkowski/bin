# Shell Conventions

Use this reference when working with shell scripts.

## Script Baseline

- Use Bash for scripts with `#!/usr/bin/env bash`.
- Catch failures early with `set -eo pipefail`.
- In standalone executable scripts, include a descriptive and accurate comment near the top that explains the script's purpose.
- Preserve existing argument handling, command wrappers, and pass-through semantics.

## Command and library documentation

Use `$doc-standards` for help, examples and comments. Show the supported invocation from the correct directory, including a Make target or wrapper when it owns the command. Use safe, correctly quoted arguments. Identify required tools, inputs, flags, environment defaults and any use of standard input. Explain what goes to standard output or standard error, meaningful exit statuses, files changed and cleanup where relevant.

For a sourced library, show how callers load it and invoke a public function. Document arguments, variables read or modified, output and return status. Warn about changes to the caller's directory, shell options or traps, and any path that exits the calling shell. Explain non-obvious portability or tool constraints where they affect use.

## External Style References

- When this repository does not state a more specific convention, use the Google Shell Style Guide and Wooledge BashGuide Practices as advisory references.
- Repository-local conventions take precedence over external style guides.

## Text Processing

- Prefer `sed` or `awk` for text manipulation when shell tooling is the right fit.
- Keep transformations readable and scoped to the command that needs them.

## Directory Scope

- When a command needs to run from another directory, use a subshell such as `(cd path && command)`.
- Avoid changing the caller's working directory as a side effect.

## Testing

- Follow `$testing-standards` for cross-language test design, coverage, fixtures, determinism, and test-layer decisions.
- Prefer validating shell changes through public or documented commands, scripts, Make targets, and argument flows.
- Do not create shell-native tests solely because the production code is shell. If the majority relevant coverage uses another language or harness, update that harness unless the changed surface is specifically a shell library or script contract tested at that layer.
- Cover relevant failure paths such as invalid arguments, missing files/tools, non-zero commands, path errors, permissions, and argument pass-through.

## Functions

- Use `$naming-standards` for concept clarity, vocabulary consistency, abstraction level, public terminology, and rename safety. Use this reference for shell-specific script, function, flag, environment variable, and file idioms.
- Keep shell flow direct until a function earns its name. Do not extract a function only because a command or pipeline can be moved behind a name.
- A one-line shell function is useful only when it explains a real command concept, centralizes a supported boundary, preserves compatibility, hides non-obvious quoting/path/cleanup semantics, removes repeated tricky command setup, or matches an established local pattern. Otherwise keep the command inline.
- Do not add wrappers for speculative reuse or to make obvious commands look more abstract.
- During refactor passes, inline functions that merely restate their only call, especially when the function name is no clearer than the wrapped command.
- In included or sourced shell library files, typically files ending in `.sh`, add comments for public functions.
- In included or sourced shell library files, functions starting with `_` are private and do not require comments.
- In standalone executable scripts, functions do not need a leading `_` just to avoid public API treatment.
- In standalone executable scripts, add descriptive and accurate comments for helper functions only when the function purpose or constraint is not already obvious from its name and local call pattern.
- Keep function names and call patterns aligned with the surrounding script.

## ShellCheck

- Use ShellCheck for linting.
- Disable ShellCheck rules only at the narrowest useful scope and only when the script actually violates an intentional pattern.
- Commonly disabled rules in this repository are `SC1010`, `SC1091`, `SC2034`, `SC2086`, `SC2154`, and `SC2155`.
