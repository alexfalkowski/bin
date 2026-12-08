---
name: change-safety
description: Use when changes may affect compatibility, documented interfaces, migrations, generated files, dependencies, or user-facing behavior. Protect APIs, commands, flags, environment variables, file formats, Make targets, docs, auth, and shell execution; use code-review for general bug finding.
---

# Change Safety

## Steps

1. Identify affected interfaces and persisted data.
2. Read `references/safety-checks.md` before proposing a new tool, dependency class, or workaround for an apparent service or SDK limitation, or editing compatibility-sensitive, security-sensitive, generated, vendored, or documented behavior.
3. Use the compatibility checks in `references/safety-checks.md` to establish
   the supported contract before proposing compatibility or migration work.
4. Update documentation and examples in the repository's existing style when behavior, usage, or migration expectations change; if no docs update is needed for a user-facing change, state why.
5. For security-specific risk analysis, pair with `$security-audit` instead of expanding this skill into a full audit.
6. For standalone output, use `references/safety-checks.md`; when embedded,
   preserve compatibility, migration, security, and generated/external-file
   facts in the caller's format.

## References

- Read `references/safety-checks.md` for compatibility, migration, security, generated-file, vendored-file, tool and dependency adoption, and documentation-scope decisions.
