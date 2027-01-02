[![CircleCI](https://circleci.com/gh/alexfalkowski/bin.svg?style=shield)](https://circleci.com/gh/alexfalkowski/bin)
[![Stability: Active](https://masterminds.github.io/stability/active.svg)](https://masterminds.github.io/stability/active.html)

# 🧰 bin

Shared executables, Makefile includes, and agent skills for projects that use this repository as a Git submodule at `./bin`.

## 🎯 Why This Exists

The projects that use this repository share the same build, lint, test, security, Docker, release, and agent-workflow glue. Keeping that glue here makes the consuming repositories smaller while giving them one supported integration path.

## 🚀 Install Or Bootstrap

Add this repository as the downstream project's `bin` submodule:

```bash
git submodule add git@github.com:alexfalkowski/bin.git bin
git submodule update --init
```

> [!IMPORTANT]
> In a fresh checkout of a project that already has the submodule, initialize it before using targets supplied by `bin`.

```bash
git submodule update --init
```

## 💻 Usage

Include only the Make fragments your project needs. The fragments derive helper paths from their own location, so downstream includes work when this repository is mounted at `./bin`. Inside this repository, the root `Makefile` includes the same fragments from `build/make/`.

For command discovery, include `help.mak` and run `make` or `make help` in the consuming repository.

```make
include bin/build/make/help.mak
include bin/build/make/go.mak
```

Go alignment targets require `betteralign` in `PATH`, with support for `-test_files` and `-fix`. Both `make field-alignment` and `make fix-field-alignment` use `betteralign -test_files` to check or fix named structs in Go source and test files; fixes preserve comments. `lint` and `fix-lint` include these targets. The service fragments provide the same alignment coverage through `go-lint` and `go-fix-lint`.

The optional `.gofa` file selects comma-separated package paths relative to the project root, for example `internal/foo,internal/bar`. Each becomes `./<path>/...`; a missing or empty file defaults to `./...`.

Alignment checks and fixes skip generated files and anonymous structs, including nested anonymous struct fields and struct literals. Generated layouts remain under the generator's control. This intentionally narrows the previous `fieldalignment` check coverage; skipped layouts are neither reported nor fixed.

HTTP and gRPC service fragments include Oxlint in `make lint` and `make fix-lint`. Use `make js-lint` to check `.js`, `.mjs`, `.cjs`, and `.jsx` files or `make js-fix-lint` to apply safe fixes to those files. Oxlint uses the consuming project's configuration and skips `bin/`, `vendor/`, and `node_modules/` directories. When a service has no matching JavaScript files, the JavaScript step of `make lint` and `make fix-lint` succeeds. Both JavaScript targets report a skip when Oxlint is missing from `PATH`.

Ruby projects typically include the Ruby fragment instead:

```make
include bin/build/make/help.mak
include bin/build/make/ruby.mak
```

Projects that use the shared git workflow can include it separately:

```make
include bin/build/make/git.mak
```

### Git Configuration

The branch targets require Git 2.23 or later for `git switch`. With Git 2.35 or later, apply the optional workflow and performance settings:

```bash
make configure
```

This sets `diff.algorithm=histogram`, `diff.colorMoved=default`, and `diff.colorMovedWS=allow-indentation-change` for diff display, plus `merge.conflictStyle=zdiff3` for conflict markers with common-ancestor context. It enables `rerere.enabled` to record and reuse conflict resolutions, and sets `rerere.autoUpdate=false` so reused resolutions can be reviewed before staging.

Performance configuration enables `feature.manyFiles` and `fetch.writeCommitGraph`, converts the current worktree's index to version 4, and runs `git gc`.

The command replaces these settings in the current repository's local Git configuration; it does not change global settings or configure submodules. Linked worktrees share this local configuration. Run it in each clone; rerunning reapplies the settings and repeats garbage collection. Use `make configure` in place of the removed `make optimise` target.

The `fetch` target contacts `origin` and prunes stale remote-tracking refs; the `sync` target inherits this behavior.

### PR Labels

The shared `pr` and `draft` targets expect one commit per PR. They read the current commit's subject and pass a label based on its conventional prefix to GitHub CLI when creating the PR. The `review` and `ready` flows inherit this behavior.

| Commit type | Label |
| --- | --- |
| `feat`, `build`, `test`, `refactor`, `release` | `enhancement` |
| `fix` | `bug` |
| `docs` | `documentation` |

Scopes and breaking-change markers do not change the type's label.

GitHub CLI must be installed and authenticated, and its default labels must be present. The script does not create labels or edit a PR after creation. Unknown types and detection failures produce warnings without blocking PR creation.

Add other existing labels with a comma-separated list:

```bash
make draft labels="dependencies,hold"
```

Labels are passed to GitHub CLI during creation; missing labels or insufficient permissions can fail that command.

### Git Worktrees

The git fragment can create local worktrees for independently checked-out feature branches. Keep the primary checkout on `master`, then create and work from a sibling directory:

```bash
make add-feature-worktree name=login worktree=../app-login
cd ../app-login
make review msg="add login flow" desc="..."
```

This fetches `origin`, creates a branch named `<username>-<random>/feat/login` from `origin/master`, and initializes submodules in the new worktree. `add-worktree` is also available when you need to provide a branch prefix directly:

```bash
make add-worktree branch=fix/login worktree=../app-login-fix
```

The shared `commit`, `amend`, and `edit-amend` targets stage changes but refuse to commit on `master`; create a branch first. The `force`, `review`, and `ready` flows use these targets too.

List and remove worktrees from the primary checkout. Removal refuses a dirty worktree and does not delete its branch:

```bash
make list-worktrees
make remove-worktree worktree=../app-login
make prune-worktrees
```

Consuming repositories choose which fragments to include and remain responsible for project-specific configuration such as service code, image names, release version files, and environment-specific settings.

### 🧪 Stage partitioned Go coverage in CI

The Go and service Make fragments provide `cov-stage` and `cov-restore`. Set `COVERAGE_WORKSPACE` to the directory shared by the CI jobs when using these commands. Staging and restoring require Ruby. The merge job also needs `gocovmerge` on its path.

```make
COVERAGE_WORKSPACE ?= $(CURDIR)/staged
include bin/build/make/go.mak
```

This default stores partitions under `staged/` in the checkout. To use a literal path from the command line or environment, quote it in the shell, such as `make cov-restore COVERAGE_WORKSPACE='/tmp/coverage reports'`. If the consumer Makefile or an earlier include runs shell commands before the Go fragment is loaded, pass CI-supplied paths and names in the environment, for example `coverage_profile="$profile" partition="$job" make cov-stage`.

Run `make cov-stage partition=http` from the consumer root with raw profiles in `test/reports/`. To select one file, pass `coverage_profile=profile.cov`. The target stages nonempty regular `.cov` files, including hidden profiles and excluding `final.cov` and symlinks, under the selected partition. The same partition can be staged again with identical contents. Different contents require a fresh workspace.

Persist each partition directory and attach the workspace in the CI merge job. With `go.mak`, `make cov-restore` merges the staged profiles into `test/reports/profile.cov`. The HTTP, gRPC, and client fragments restore `profile.cov` from partition `http` as `test/reports/http.profile.cov` and keep existing reports.

For services, `make coverage` merges all visible, nonempty regular `.cov` files directly under `test/reports/`, excluding symlinks and `final.cov`. Use a Ruby regular expression in `.gocov` to exclude source paths from the merged profile. The default is `test|\.pb|main\.go`.

Service targets that run `sanitize-coverage` remove the merged inputs once they publish `final.cov`, before generating HTML or function reports. Stage or save raw profiles first if you need them again. A merge or filtering failure keeps the inputs and the previous `final.cov`. Check `test/reports/filter/gocovmerge.log` for merge errors. After a successful merge, restore or regenerate the inputs before rerunning coverage.

For a staged-only service report in a reused checkout, keep the workspace outside `test/reports/`, save any report artifacts you need, and run the following commands in order.

```sh
make clean-reports
make cov-restore
make coverage
```

If your merge requires a complete matrix or a particular profile mode, validate those requirements before merging staged inputs. Stage only profiles from the same source revision.

## 🤖 Agent Skills

This repository also ships shared agent guidance in `skills/`. Each skill is a `skills/<name>/SKILL.md` file that works with both OpenAI Codex and Claude Code; `skills/<name>/agents/openai.yaml` carries the Codex-specific interface and invocation policy.

For nontrivial changes, agents follow the [local pattern rules](AGENTS.md#local-pattern-binding) and explain where the behavior belongs before editing. A useful warning makes the effect on callers clear. For example, “Existing importers run through the job scheduler. A standalone importer would require operators to schedule it separately. I recommend registering it with the existing scheduler.”

Agents [verify each review finding](AGENTS.md#scope-and-approval) before recommending a fix, even when several reviewers flag the same blocker. If you ask an agent to address all review comments, it must still reject unsupported claims.

For reusable components and shared tooling, agents [check downstream usage](skills/references/finding-severity.md#downstream-usage) before confirming a finding and again before implementing it. They inspect the GitHub inventory and local checkouts read-only.

Skills support natural-language selection by default. `review-pr` keeps that behavior for explicit requests such as `prepare a review PR from these local changes`, as well as `$review-pr` in Codex or `/review-pr` in Claude Code. Those requests run its review, validation, commit, force-push, and draft-PR workflow; asking only for a code review authorizes the review. See [the review-pr skill](skills/review-pr/SKILL.md) for its authorization gates.

For guidance on vanilla JavaScript and native browser APIs, invoke [JavaScript Standards](skills/javascript-standards/SKILL.md) with `$javascript-standards` in Codex or `/javascript-standards` in Claude Code.

To investigate recurring skill failures, attach sanitized conversation excerpts and name the target skill. For example, in this repository use `$evaluate-skill retrospective in skills/code-review` in Codex or `/evaluate-skill retrospective in skills/code-review` in Claude Code. Use `bin/skills/code-review` in projects that vendor this repository at `./bin`. [Retrospective mode](skills/evaluate-skill/SKILL.md#retrospective-mode) uses only the examples you select. It never searches your conversation history or edits the skill. Ordinary evaluation defaults to inspecting the skill text.

Skill maintainers must keep invocation settings consistent across assistants:

| Selection mode | Claude Code `disable-model-invocation` | Codex `policy.allow_implicit_invocation` |
| --- | --- | --- |
| Natural-language selection (default) | `false` or omitted | `true` or omitted |
| Named invocation only | `true` | `false` |

These settings control discovery; the skill instructions and `AGENTS.md` define task authorization. `make skills-lint` checks the boolean values and agreement between the two settings. Field behavior is documented in the official [Claude Code skill docs](https://code.claude.com/docs/en/skills#control-who-invokes-a-skill) and [OpenAI skill docs](https://learn.chatgpt.com/docs/build-skills).

### Share ledger entries on GitHub

Find and audit skills still write a local Markdown file. Review the file before publishing it. The working repository needs GitHub Issues enabled and an authenticated GitHub CLI with permission to create issues. Each confirmed entry becomes a separate issue visible to that repository's readers. Keep sensitive findings private.

Publishing removes each verified entry from the local ledger and deletes the file when only its heading and whitespace remain. Separate notes stay local. Save a private copy first if you need the original ledger. Use one publisher per file.

| Step | Codex | Claude Code |
| --- | --- | --- |
| Find code issues | `$code-issues-find in internal/client` | `/code-issues-find in internal/client` |
| Publish the reviewed file | `$ledger-publish in internal/client/ISSUES.md` | `/ledger-publish in internal/client/ISSUES.md` |
| Implement a published entry | `$code-issues-implement #142` | `/code-issues-implement #142` |

[Ledger Publish](skills/ledger-publish/SKILL.md) works with the code, test, documentation, feature, project and reliability ledgers. The entry heading, including its ID, becomes the issue title. The Markdown below it becomes the body. No labels or new configuration are required.

New entries describe the problem in the title, for example `ISSUE-1: Client retries requests after cancellation`. The body starts with a one-sentence summary followed by the classification table. Under **Expected Behavior**, write the rules in plain language. Under **Verification**, explain how to check each rule. See the [configuration reload example](skills/reliability-gaps-implement/references/ledger-format.md#example-of-a-recovery-path).

**Migrating older entries.** No bulk migration is needed. Publishing preserves the original text, and existing GitHub issues can stay as written. When you next revise a local entry, follow the [writing guide](skills/references/gap-workflow.md#writing-entries). Keep the ID, scope, evidence, constraints and decisions.

Read each Given/When/Then row with any conditions above the table. For example, `Caller cancelled the request | Retry becomes due | Client skips the retry` becomes “If the caller cancels a request before a retry is due, the client skips that retry.” Combine rows only when the rules and checks still cover every outcome, including failures and guarantees. Leave existing Cucumber scenarios in place.

After an interruption, rerun the publish step on the remaining file. The skill reuses a single exact open match. Closed matches, changes to the title or body and multiple possible matches leave the entry local. Resolve reported conflicts before retrying. Use the linked issue as the source of truth only when the report confirms the transfer is complete.

Replace `#142` with the returned GitHub number. The matching implement or fix skill reads the issue's scope in any checkout of the same repository. Local IDs such as `ISSUE-1` still select the local file. Implementing an issue doesn't authorize commenting on it or closing it.

If you plan to open a draft PR, [include `bin/build/make/git.mak`](#-usage) in your Makefile to provide `make review`. Make your changes on a [separate branch](#git-worktrees) because the shared workflow refuses to commit on `master`. Leave the changes uncommitted, even if you start a new conversation, so `review-pr` can create the PR's single commit with the issue footer.

The review skill puts the issue footer in both the commit message and the PR description. Editing the description alone leaves the footer in the commit. For a fully validated fix targeting the default branch, the skill normally uses `Closes #142`. The issue stays open during review and [GitHub closes it on merge](https://docs.github.com/en/issues/tracking-your-work-with-issues/using-issues/linking-a-pull-request-to-an-issue) if automatic closing is enabled.

To keep a resolved issue open, ask the skill to use `Refs #142` or omit the reference entirely. The skill also uses `Refs #142` for partial or unverified work and when the base branch differs from the default or is uncertain. If the skill can't verify which issue the changes address, it omits the footer.

| Open a draft PR | Codex | Claude Code |
| --- | --- | --- |
| Use the issue from the implementation handoff in this conversation | `$review-pr` | `/review-pr` |
| Name the issue in a new conversation | `$review-pr for #142` | `/review-pr for #142` |
| Keep the issue open after merge | `$review-pr for #142, keep the issue open` | `/review-pr for #142, keep the issue open` |

### Codex

Codex discovers repository skills from `.agents/skills`, so wire a downstream repository once with the shared bootstrap, then commit the result:

```make
include bin/build/make/codex.mak
```

```bash
make codex-init
```

This creates a `.agents/skills` symlink to `bin/skills`, a `.codex/config.toml` symlink to the shared permission profile in `bin/build/codex/config.toml`, and a `.codex/rules/bin.rules` symlink to the shared execution guardrails. A repository-owned real config or rule file is left untouched. Every later clone can invoke shared skills with `$`, for example `$code-review`, and receives the shared permissions after the one-time project trust prompt. Repositories with an existing real config can merge the shared settings explicitly.

The permission profile requires Codex 0.138.0 or later. It confines routine commands to the workspace while making workspace Git metadata and the standard Go, RuboCop, golangci-lint, and Trivy caches writable. It grants read access to common host credential locations, permits outbound network access, and allows writes to standard system temporary directories. Every `make` invocation runs outside the sandbox without prompting, except `make pr`, `make draft`, `make merge`, `make ready`, and `make review`, which stay approval-gated because they create, merge, or force-push a pull request. Direct cleanup inside writable sandbox roots is allowed, direct recognized remote and external-system changes require approval, and catastrophic commands are forbidden. Root `.env` and `.env.*` files remain protected, while nested dependency environment files and `.envrc` files are allowed for native dependency workflows. The active agent configuration provides runtime approval guardrails; `AGENTS.md` continues to define task scope and workflow authorization.

> [!WARNING]
> The shared profile is only for trusted repositories. Make targets run outside the sandbox and inherit the user's host access, while sandboxed commands can read configured credentials and send data over the internet. Review executable repository content, Makefiles, and dependency scripts before using it.

Legacy `sandbox_mode` settings and the `--sandbox` CLI flag take precedence over permission profiles. Remove those overrides when the shared profile should be active.

Codex loads project config and rules only for trusted repositories. Put per-machine additions in `~/.codex/config.toml` and `~/.codex/rules/default.rules`; Codex also records accepted persistent command prefixes in that user rules file. Re-run `make codex-init` only when the shared paths move. Updates to the shared profile or rules propagate with the next `bin` submodule update; fully restart the Codex CLI process afterward, since Codex loads rules at process startup and a new session or prompt within an already-running process does not pick up the change.

Codex reads `AGENTS.md` separately for repository instructions. Downstream repositories should still point agents at the shared instructions instead of copying the skill list:

```markdown
## Shared guidance

Use `bin/AGENTS.md` for shared skills and cross-repository defaults.
```

### Claude Code

Claude Code does not scan submodules; it only loads skills from `.claude/skills/` and instructions from `CLAUDE.md`. Wire a repository once with the shared bootstrap, then commit the results:

```make
include bin/build/make/claude.mak
```

```bash
make claude-init
```

This creates a `.claude/skills` symlink to `bin/skills`, a `.claude/settings.json` symlink to the shared permissions baseline in `bin/build/claude/settings.json` (unless the repository owns a real, non-symlink `settings.json`), and a managed block in `CLAUDE.md` that imports the local and shared `AGENTS.md`. All are committed, so every later clone works with no per-machine setup beyond the one-time workspace trust prompt. Invoke a skill as a slash command, for example `/code-review`. Re-run `make claude-init` only when the shared skills directory moves; adding a new skill or updating the permissions baseline needs no downstream change because the symlinks target shared paths that follow `bin`.

The baseline starts in Claude Code's default permission mode, enables the Bash sandbox, and routes direct Bash commands through the `permissions` allow, ask, and deny guardrails. Direct Bash is broadly allowed without prompting while it remains sandboxed; project-local operations stay autonomous, recognized remote and external-system changes require approval, and catastrophic commands are forbidden. The unsandboxed escape hatch is disabled. The sandbox grants write access to the workspace, the standard Go, RuboCop, golangci-lint, and Trivy caches used by project commands, and standard system temporary directories. This means an allowed Bash redirect, `sed -i`, `rm`, or similar command can mutate workspace files without an Edit prompt; use this baseline only in trusted repositories and prefer diff-reviewable edits where practical. Every `make` invocation is excluded from the sandbox and allowed without prompting, except `make pr`, `make draft`, `make merge`, `make ready`, and `make review`, which require approval because they create, merge, or force-push a pull request. Built-in file edits stay scoped to the workspace, and the active agent configuration provides runtime approval guardrails while `AGENTS.md` defines task scope and workflow authorization.

Permission-baseline updates propagate with the next `bin` submodule update; fully restart the Claude Code process afterward, since `settings.json` is read at process startup and a new conversation within an already-running process does not pick up the change.

> [!WARNING]
> The shared baseline is only for trusted repositories. Make targets run outside the sandbox and inherit the user's host access. The Bash sandbox permits broad reads and configured cache writes, and it does not impose blanket secret-read restrictions. Review executable repository content, Makefiles, and dependency scripts before using it.

Put per-repository or per-machine permission tweaks in the gitignored `.claude/settings.local.json`, which Claude Code merges over the baseline. Wiring the `*-template` repositories once pre-wires every repository generated from them.

Update `AGENTS.md` when the shared skill set, composition rules, or repository workflow guidance changes.

## 🛠️ Operations

This repository is shared tooling. Changes can affect every downstream project that vendors it, so prefer small compatible changes and validate through the repository Make targets.

Some helpers intentionally depend on tools or services outside this repository: Docker helpers assume the consuming project supplies image names and release version files; the shared Go Dockerfile uses `Dockerfile.dockerignore` next to the Dockerfile, which takes precedence over a consuming repository's root `.dockerignore`; security helpers assume Trivy is available; shell and Dockerfile lint targets depend on `shellcheck` and `hadolint`; `build/docker/env` pulls, rebases, and updates submodules in an existing sibling `../docker` checkout, or uses SSH to clone `git@github.com:alexfalkowski/docker.git` there when missing.

Trivy repository and image scans use `--quiet` to suppress progress bars and log output. Scan results are still printed, and critical vulnerabilities cause a nonzero exit status.

The service fragments build fully static Docker images by default (`static=1`). Set `static=0` to allow native shared-library dependencies, such as those used by DuckDB:

```bash
make build-docker platform=arm64
make build-docker platform=arm64 static=0
```

The option accepts only `0` or `1` and also applies to `test-docker` and `release-docker`. For Go services, `static=0` enables CGO, removes forced static linking, and uses `gcr.io/distroless/cc-debian13` to match the Debian Trixie builder. The builder already includes the C/C++ toolchain; libraries beyond the supplied C/C++ runtime may require additional development packages and runtime libraries. The build wrapper supplies the CGO setting, linker flags, and runtime image together; direct Docker builds use static defaults.

`make manifest-docker` requires Docker Buildx and `jq`. It reads the release version from `APP_VERSION_FILE` (default `/tmp/workspace/release-version.txt`). Outside CircleCI master releases, it skips when that file is absent. An existing version must contain exactly the intended `linux/amd64` and `linux/arm64` child digests and platforms. Matching versions are left in place and `latest` is still published. Conflicts and inspection failures stop publication. Recognized transient registry failures use at most three attempts with exponential backoff and jitter; permission and content errors are not retried. Both tags use the verified child digests, and a version push that fails transiently is inspected again before another push.

### 🐳 CircleCI master releases

The push and manifest helpers verify that the app checkout matches `CIRCLE_SHA1` and fetch `origin/master` before publishing. A superseded commit logs both SHAs and skips publication. Fetch failures, unverifiable checkouts, and commits outside the fetched master history fail the job. The serialized manifest job checks again before writing the version tag or `latest`, including retries.

Update the app's CircleCI workflow alongside the `bin` submodule. Keep `release-version.txt` as the version job's output and keep the app checkout at the pipeline commit. The default workspace is `/tmp/workspace`.

- After `make release-docker`, persist only `release-version.txt.amd64-pushed` from the amd64 job and only `release-version.txt.arm64-pushed` from the arm64 job. Each contains the version after a successful push and is empty after a skip.
- Attach the workspace in the serialized manifest job after both push jobs. `make manifest-docker` requires both push result files. If the version file is absent, the job skips only when both results are empty. If a version was assigned, each nonempty result must match it, and an empty result skips publication. A missing result fails the job. Persist only `release-version.txt.published` from the manifest job when there is a downstream deploy job. It contains the version once both manifest tags are published and is empty after a skip.
- Keep deploy dependent on the manifest job and attach the workspace before running `deploy`. With the shared `alexfalkowski/release` image at 8.59 or later, `deploy` checks `.cd`, skips an empty publication result, and fails if an opted-in app has no publication result. It accepts `APP_VERSION_FILE` with or without the `.published` suffix. An older image still needs a caller check that skips an empty result, fails on a missing result, and passes the published version file to `deploy`.

For a custom `APP_VERSION_FILE`, persist the same suffixes alongside that file.

### 📦 Publish a versioned Buf module

Run `make proto-push` from a gRPC project root or `make push` from a Buf module directory that includes `buf.mak`. The target reads the release tag from `APP_VERSION_FILE` (default `/tmp/workspace/release-version.txt`) and publishes with that tag as the Buf Schema Registry label. A missing file skips publication.

## 🔗 References

- `make` or `make help`: current command catalog for this repository.
- `build/make/*.mak`: reusable Makefile fragments for downstream projects.
- `build/codex/init`: one-time Codex wiring for a consuming repository (run via `make codex-init`).
- `build/codex/config.toml` and `build/codex/rules/default.rules`: shared Codex permission profile and execution guardrails.
- `build/claude/init`: one-time Claude Code wiring for a consuming repository (run via `make claude-init`).
- `build/docker/go/Dockerfile`: shared Go service Dockerfile template.
- `build/docker/go/Dockerfile.dockerignore`: shared Docker build-context exclusions for the Go service Dockerfile.
- `build/make/grpc.mak`: shared gRPC and protobuf targets, including `proto-breaking`.
- `quality/`: shared feature, benchmark, and coverage helpers.
- `test/`: repository validation runners and report artifacts.
- `AGENTS.md`: repository instructions, shared skills, and agent operating rules.
