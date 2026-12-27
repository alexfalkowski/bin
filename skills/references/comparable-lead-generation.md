# Comparable Lead Generation

Similar repositories suggest leads. Use the same inventory to find actual consumers for the [downstream usage check](finding-severity.md#downstream-usage).

## When To Use

Use comparable lead generation for broad or ambiguous scopes, shared tooling, service templates, reusable libraries, project workflow reviews, reliability reviews, test-harness reviews, documentation audits, and feature discovery.

You may skip optional comparisons for narrow or locally explained scopes, time or access limits, or parity alone. This never waives consumer discovery, even for a single finding or implementation.

## Discover Consumers

1. Use [GitHub inventory](#github-inventory-first) and [local checkout mapping](#local-checkout-mapping) below. Search manifests, lockfiles, imports, submodule pins, Make includes and CI commands across repository types. Follow indirect use through wrappers. Inspect consumers read-only within authorized access.
2. For each relevant consumer, check how current the checkout is. Identify its revision and the dependency version actually selected, including replacements, vendoring and overrides. Inspect the implementation at that pin and compare it with the revision under review. Separate current exposure from what would change on upgrade.
3. Trace the supported entry point through configuration, defaults, call sites and lifecycle. Inspect consumer tests, workarounds and relevant commit diffs. For each candidate, verify that all necessary conditions coincide on one path. Check inputs, ordering, failure, state reuse, retries and cleanup where relevant. Identify guards that prevent the trigger and the cost of any workaround.
4. State the search scope, matches and exclusions. Distinguish no consumer found from a consumer that avoids the trigger. Limit both claims to inspected revisions. Report incomplete inventory, missing or stale checkouts, inaccessible pins and unavailable history as evidence gaps.

## GitHub Inventory First

Treat the GitHub owner as the canonical inventory and local checkouts as the evidence cache.

Default owner selection:

1. Use the owner explicitly named by the human.
2. Otherwise derive the owner from the current repository's `origin` using [local checkout mapping](#local-checkout-mapping).
3. In this repository ecosystem, use `alexfalkowski` when the owner is still ambiguous.

Use `gh repo list` when GitHub network/auth access is available and approved:

```sh
gh repo list <owner> --limit 1000 \
  --json nameWithOwner,sshUrl,url,isArchived,isFork,primaryLanguage,repositoryTopics,pushedAt
```

If GitHub access is unavailable or unauthorized, record inventory as `blocked` and continue with identifiable local checkouts. Account for truncated lists and access limits before drawing conclusions about coverage.

## Local Checkout Mapping

Do not hard-code a machine-specific checkout path into a skill. Discover local checkouts from configured or inferred roots:

1. Use `CODEX_REPO_ROOTS` when set. Treat it as a colon-separated list of search roots.
2. Otherwise search the current repository's parent directory and, when useful, its grandparent directory.
3. If no plausible local checkout root exists and comparable evidence is needed for credible confidence, ask the human for a local checkout root.

Remote URLs can contain credentials. For the current repository and each candidate, capture both standard output and standard error from the `origin` lookup inside the local process that parses the URL. Never send raw URLs or Git errors to tool output, logs or reports.

For SSH, HTTPS and `ssh://` remotes, verify the GitHub host and extract the owner and repository from the path. Emit only a validated `owner/repo`. If the lookup fails or the identity is ambiguous, leave the checkout unmatched and report the evidence gap.

Match normalized origins against the GitHub inventory. When inventory is blocked, verify the owner and repository from the origin and mark coverage as local only. Treat unmatched local directories, forks, mirrors, vendored submodules, generated repos, and archived repos as supporting context only unless the selected scope explicitly owns them.

## Selecting Comparables

Prefer a small, relevant comparison set:

- same archetype: service, library, shared tooling, Docker/infra, Ruby/static;
- same public surface: gRPC, HTTP, CLI, package API, Make fragment, test harness, release workflow, or operator workflow;
- same shared dependency or template family;
- recent activity or recent changes in the same area;
- known consumers of the package, helper, command, or shared `bin` behavior.

Record which comparables were checked and why. For broad no-finding closeout, also record relevant comparables that were skipped, blocked, or deferred.

## What To Compare

Use comparables to generate leads for the selected skill:

- `code-issues-find`: contract drift, sibling error cases, adapter mappings, generated/provider values, compatibility behavior, and supported call paths.
- `test-gaps-find`: dominant harness shape, feature/scenario coverage, failure-path coverage, fixtures, flaky-test controls, fuzz/benchmark/race/property tests, and wrong-layer tests.
- `doc-gaps-audit`/`doc-gaps-fix`: README shape, command help, API examples, operational notes, migration notes, configuration docs, and discoverability.
- `feature-gaps-find`: product-facing capabilities, service-author ergonomics, operator diagnostics, extension points, and first-use workflows.
- `project-gaps-find`: Make targets, CI jobs, setup, command discovery, validation preflight, release/versioning, generated checks, and shared tooling ownership.
- `reliability-gaps-find`: health/readiness, startup/shutdown/drain, overload, timeout/retry/backpressure, observability, rollback, recovery, and deployment controls.

## External Frameworks

Use external frameworks only as lead-generation checklists, not as acceptance evidence:

- DORA for delivery, deploy, change failure, and recovery leads.
- SPACE or DevEx-style frameworks for balanced productivity signals and avoiding activity-only conclusions.
- OpenSSF Scorecard-style checks for security and project-health leads.
- Backstage/catalog scorecard ideas for ownership, metadata, discoverability, service classification, and operational maturity leads.

Do not record a finding merely because a comparable repository or framework has something the target lacks. First prove the target repository owns the surface, the current limitation is real, the audience benefits, and the smallest fix fits local patterns.

## Accounting

Include comparable evidence in the selected skill's normal lead accounting:

- `Confirmed`: the lead passed the selected workflow's reproduction, usage and ownership checks.
- `Rejected`: comparable pattern does not fit, is already covered, or is only parity/taste.
- `Routed`: lead belongs to shared `bin`, another repository, an upstream library, a third-party tool, or another ledger skill.
- `Deferred`: exact comparable repo or framework area not reviewed deeply.
- `Blocked`: GitHub inventory, local checkout mapping, auth, network, or local root discovery was unavailable.
