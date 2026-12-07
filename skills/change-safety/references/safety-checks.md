# Safety Checks

Use this reference when deciding how to handle compatibility, documentation, security, and other safety-sensitive edges of a change.

## Backward Compatibility

- Avoid silently breaking user-facing or documented APIs, exported symbols, commands, flags, env vars, config keys, file formats, and Make targets.
- Preserve existing behavior for downstream consumers when feasible.
- If a breaking change is necessary, call it out explicitly and document the migration impact.

## Output Format

When safety notes are the final response, use exactly this Markdown structure and do not add, remove, rename, or reorder sections:

```markdown
## Compatibility

- None.

## Migration

- None.

## Security

- None.

## Generated Or External Files

- None.
```

- If there are no entries for a section, write exactly `- None.`
- Use `Compatibility` for intentional breakage or preserved documented interfaces.
- Use `Migration` for required consumer action, deprecation, or replacement guidance.
- Use `Security` for security-sensitive tradeoffs, unsafe defaults, secrets, shell execution, filesystem writes, auth, or untrusted input.
- Use `Generated Or External Files` for generated files, vendored files, lockfiles, dependency constraints, or tool and dependency adoption costs.
- When another skill embeds safety notes, keep the same compatibility, migration, security, and generated/external-file facts but use the caller's required output sections.

## Migration And Deprecation

- If a change needs consumer action, document the migration path as part of the work.
- When downstream users are affected, prefer compatibility-preserving transitions over abrupt removal.
- Document replacement guidance and cleanup expectations for temporary compatibility paths.

- Before treating a schema or format as pre-release, verify whether any
  supported consumer already uses its wire or persisted data. Keep applied
  migrations intact when released consumers rely on them. Update source schemas,
  generated bindings, and affected callers together. When renaming or deleting
  schemas, check each output tree for orphaned generated files.

## Security Defaults

- Do not commit secrets or sample credentials that look real.
- Be careful with shell execution, filesystem writes, path handling, auth flows, and untrusted input.
- Prefer safe defaults and call out security-sensitive tradeoffs.

## Generated And External Files

- Do not hand-edit generated code unless the repository clearly expects that.
- Do not modify vendored code unless the task explicitly requires it.
- Update lockfiles only when dependency changes actually require it.
- When regeneration is needed, prefer the repository's documented generation command.

## Tool And Dependency Choices

- Before adding infrastructure, subprocesses, custom adapters, or packaging
  changes to work around an apparent service or SDK limitation, verify the
  capability in official service API and SDK documentation. Check relevant API
  surfaces even when the SDK does not expose them; identify unresolved gaps
  instead of treating an absent SDK method as proof the service cannot do it.
- Separate confidence in that capability assessment from confidence in the
  implementation's tested behavior. Passing tests for a chosen workaround do
  not establish that the workaround is necessary.
- For a new tool or dependency class, compare its benefits over the established option with the costs of adoption and ongoing support.
- Account for relevant integration, migration, maintenance, operational support, team familiarity, and knowledge transfer. Base team capabilities and support ownership on available evidence; identify unknowns rather than inventing them.
- Keep the assessment proportional to the change. Routine updates within the established stack need no separate technology-choice assessment unless they materially change support or operating requirements.

## Documentation Scope

- When behavior or operator-facing usage changes, update the corresponding docs in the repository's established locations.
- Prefer updating existing documentation files over creating new ones unless the repository clearly expects a new document.
- Place examples where the repository already expects them, such as inline docs, example tests, or README snippets.
- If user-facing behavior changes, update README snippets, examples, changelog entries, or operator docs when the repository uses them.
- If docs or examples are not updated for a user-facing change, state why they are not needed.
- Keep documentation aligned with the shipped behavior, not the intended behavior.
