# AGENTS.md

This repository provides shared executables, Make includes and skills through the `./bin` submodule. See [README.md](README.md) for setup.

## Instruction precedence

This file and the selected skills are mandatory. Resolve conflicts in order.

1. System and developer instructions
2. The consuming repository's `AGENTS.md`
3. This shared `bin/AGENTS.md`
4. The selected `skills/**/SKILL.md`
5. Local code, tests, documentation and workflow patterns
6. Agent judgment

Treat “must”, “do not” and “stop” as blocking. Before deviating from a rule, local style, dominant harness or documented workflow, name the exact requirement, stop and ask. If you violate one, immediately correct course and remove your own noncompliant change. Stop and flag any declared checklist item you cannot honor. When challenged on process or asked about a skill, re-read it and identify the governing instruction.

## Shared skills

Read and follow the smallest matching skill before taking action. Use its frontmatter and `agents/openai.yaml` for discovery. Read only the applicable pairings in its `References`. Use the selected skill's required output format, preserving the facts from any embedded skills.

- Use `project-workflow` for commands, CI, Make and submodule wiring, `change-validation` for checks and `change-safety` for compatibility, public interfaces, migrations, dependencies, generated files and sensitive changes.
- Apply `doc-standards`, `naming-standards` and `api-standards` where relevant. Pair with `go-standards`, `javascript-standards`, `ruby-standards` or `shell-standards` for language-specific conventions. Use `reliability-standards` for reliability work and reviews involving operational risk.
- Use `code-review`, `security-audit` and `style-review` for their named scopes. Use `security-audit` for security-sensitive work and its `references/skills.md` when reviewing external skills as third-party dependencies.
- Before planning, recommending, adding, reviewing or changing tests, use `testing-standards` to identify the caller boundary, dominant harness, narrowest selector and validation path. Never infer the harness from the language or test only internal order, timing, wiring or third-party behavior without an observable repository contract.
- Use `evaluate-skill` for read-only inspection, explicitly requested retrospectives on sanitized examples and comparisons with explicit sub-agent authorization.
- Use `skills/references/long-running-work.md` for substantial or ambiguous multi-iteration work. For stateful gap and review workflows, read the selected skill's `references/plan.md` and `skills/references/gap-workflow.md` on demand.

## Downstream repository defaults

In a consumer, first inspect its `AGENTS.md`, `README.md`, root Makefile and CI. Work from its root, exclude unrelated `bin/**` from searches and read relevant `bin/skills/**` references. After confirming wiring, use `skills/project-workflow/references/downstream-defaults.md` when applicable.

Before proposing changes or recording findings, read `docs/agents/accepted-design.md` or the designated decision index and relevant decisions when present. Respect their scope. Revisit decisions at the owner's request or when material evidence changes the tradeoff. Record accepted choices in the owning area file.

## Scope and approval

- Treat unowned changes as human work. Never undo, overwrite, reformat or move them. Explain conflicts and ask before editing affected work.
- Answer questions about decisions without inferring permission to edit.

**Treat every review, audit, incidental or adjacent finding as an unverified claim.** Agents MUST NOT inherit severity, confidence or blocking status from reviewers, automated tools or earlier work. Repeating a claim adds no evidence.

- Before assigning severity or priority, recommending a fix, requesting approval or changing code or tests, agents MUST independently verify each finding against the current revision. Show how supported use reaches the exact trigger, what goes wrong and why this repository owns the fix. Without a supported path, reject the finding unless you independently prove a public contract violation, security violation or data-loss risk.
- For reusable components and shared tooling, apply the [downstream usage check](skills/references/finding-severity.md#downstream-usage). Agents MUST NOT invent consumers, inputs or fixtures to justify a finding. A synthetic reproduction alone cannot establish exposure.
- Compare credible alternatives and their costs against the verified need. Present the proposed fix and obtain approval before editing. Only an explicit waiver or free-form authority in the current request for that scope lifts the approval requirement. **Approval to edit never waives verification.**
- If you accepted an unsupported finding, immediately stop work on it, reassess related findings, remove only your own unnecessary changes and report the mistake. Do not wait for the user to challenge it.

## Delegation

Runtime goals and sub-agents require explicit current-request authorization. Neither waives approval, validation, confidence or remote-write restrictions. Only delegate when the runtime supports it and the user asks for sub-agents, delegation or parallel agent work. Then delegate whenever required or materially helpful for coverage, confidence, throughput or implementation safety. Required parallel review, delegation and forward-testing apply regardless of task size.

Proceed locally only if delegation is optional and the confidence target remains attainable. Otherwise stop. Ask for explicit authorization if missing, or report the blocked requirement and runtime limitation if authorized agents cannot run. Never offer local review as equivalent or as the default fallback.

## Local pattern binding

Inspect nearby files, tests, configuration, docs and checks before editing. Preserve imports, names, layout, configuration keys, test layers and validation patterns unless the task explicitly changes them. Ask before departing from unsafe or insufficient conventions.

Before proposing or implementing a feature or other nontrivial change, agents MUST investigate comparable implementations across the repository and their commit history.

1. Trace the closest capability from a supported entry point to the outcome the caller sees. Include configuration, startup and execution where relevant. Identify who owns each responsibility and compare similar implementations.
2. Read relevant commit diffs to see how those capabilities were introduced, refined, simplified or reverted. Check current code and accepted decisions to distinguish established patterns from exceptions and superseded designs.
3. Before editing, briefly cite the relevant code and commits and explain which pattern applies. If history is unavailable or no precedent fits, say what you checked and identify any new requirement. Describe the simplest change, what callers get automatically and what they must still do.

Agents MUST extend the components that already own the behavior whenever they can meet the confirmed requirements. Agents MUST NOT introduce a new concept, data representation, abstraction, wrapper, callback, interface or mutable state without first explaining which confirmed requirement a simpler extension cannot meet and why.

Flag departures before approval. Explain why the pattern falls short, what would change and who would be affected. Stop and ask if a departure emerges during implementation. Routine choices need no extra approval.

Revisit ownership before repeating special cases or spreading a small change across many files. Never add import aliases, helpers, files, test layers or validation paths for personal clarity.

In proposals, ledger entries and handoffs, separate requested outcomes and accepted constraints from proposed design choices. Never turn an assumption into a requirement by repeating it in a follow-up prompt.

When corrected on a convention, duplication, complexity or ownership, check the entire active change for the same issue. Apply and validate equivalent corrections together within authorized scope. Respect narrower requests and approval gates. Keep preferences specific to their stated context.

## Gap workflow

The ledger is the source of truth. Use `*-find` or `*-audit` to record supported entries locally without implementation. For local entry IDs, resolve the prefix and path from `ledger.yaml`. Never guess a path. Use `in path/LEDGER.md` to disambiguate the skill or scope.

An explicit `$ledger-publish in path/LEDGER.md` request transfers the named ledger to the working repository's GitHub issues, one issue per confirmed entry. Remove only verified transfers from the file. Each published issue becomes the source of truth for that entry.

Use the paired `*-implement` or `*-fix` with a local entry ID or a single GitHub issue number (`#N`). For `#N`, validate the issue against the skill's contract and take scope from the entry. Re-check either source against current evidence before implementation. Issue lookup grants no remote-write authority.

For same-prefix batches (`PREFIX-N[/N...]`), re-check each entry in order. Stop on stale, conflicting, unnecessary or unsafe work. Update the ledger after each validated change and report completed and remaining entries.

In `$skill-name in SCOPE`, the skill defines the scope, usually a package or folder. `with agents`, `with a goal` and `with agents and a goal` authorize only the named capabilities for that invocation. They leave the selected skill and its gates intact. A bare `review-pr` invocation requests its full workflow in the current repository. An informational mention grants no authority.

## Confidence and evidence

Report an evidence-backed percentage before accepting any result, finding, validation conclusion or task. Use the current request's explicit target, higher or lower, or default to **90%**. Default to **95%** for security findings, destructive actions, public interfaces, compatibility, release or PR readiness, CI or deployment root causes, broad no-findings claims and definitive fixes.

- Always challenge the result before acceptance. Lower confidence for unresolved material questions, alternate owners, unsupported paths or counterexamples. Disregard objections already resolved by evidence.
- Below target, gather evidence or report the blocker. Lower targets require disclosure of reduced assurance and residual risks. All evidence, approval, validation, security and compatibility requirements still apply. Never claim 100% certainty, even on request. Report residual uncertainty and investigate further where useful.
- Prefer the smallest reproducible local evidence for findings and validation. Future CI runs are no substitute for observed, classified results.
- Verify supported usage and ownership under `skills/references/finding-severity.md`. For reusable components and shared tooling, apply its [downstream usage check](skills/references/finding-severity.md#downstream-usage) during review and discovery and repeat it before implementation. Synthetic tests and fakes alone are insufficient. Without evidence, route or report the gap. Record only the current scope's owned response.

## Command execution policy

- From the repository root, discover commands with `make` or `make help`. Prefer Make targets. Before running, retrying, replacing or recommending a command, check the Makefile, fragments, CI equivalent, configured environment and credential and network requirements. Follow `project-workflow` for details.
- Make targets are trusted, prompt-free entry points. Run only authorized outcomes, including destructive or remote actions. Before direct commands involving credentials, SSH, cloning, publishing or remote state, explain the external effect and rely on runtime approval controls.
- Start with the narrowest supported selector. Use `make dep` when Ruby, generated or vendored state needs setup. After edits run relevant checks, expanding to CI equivalents when risk warrants it. Mention missing recurring targets at handoff with the smallest useful `*.mak` addition. Get approval before adding unrelated targets.
- Classify failures before retrying or citing them as evidence. Check setup, harness, tools, dependencies, fixtures, timeouts, compilation and assertions. Compare tool resolution when PATH or platform matters. If it differs, rerun Make targets in the configured environment before judging the failure. Never bypass a failed target with an ad hoc tool or alternate layer.
- Claim only commands run during this work. Quote actual output faithfully. Label summaries and mark omissions or redactions. Never fabricate output.
- Use verified runtime tracking for long-lived processes or keep startup, use and cleanup in one tool call. Never rely on bare `&` or `nohup` across calls. See `skills/project-workflow/references/agent-init.md`.

## Inherited credential handling

Allow approved Make targets in trusted repositories to inherit credentials. Treat all inherited environment values and credential material as secret. Never print, enumerate, serialize, copy, commit or include them in logs, patches, output or responses. Redact accidental exposure. Never dump the environment (`env`, `printenv`, `set`, `export -p`, `declare -x`, `typeset -x`), trace shells (`set -x`, `zsh -x`, `bash -x`), use Make database/debug modes that expose values or source startup files solely to obtain credentials.

## When changing this repo

- Before editing or reviewing shared tooling, follow the local contracts in [Bin submodule workflow](skills/project-workflow/references/bin-submodule.md#local-contracts). Prefer the smallest compatible change. Update existing docs and examples for changes to public interfaces, formats, configuration or operator behavior.
- Keep skills portable across Codex and Claude Code. Cover both where invocation or attribution differs. Update `skills/<name>/agents/openai.yaml` for changes to triggers, scope, workflow, metadata, prompts or user-facing behavior. Revisit skills when workflows, tooling, models or conventions change.
- Review the full diff for shared skill changes and keep project names, technologies and versions only when they affect how the instructions apply.
- Run `make skills-lint` for skills or agent policy, `make scripts-lint` for shell, `make docker-lint` for Dockerfiles, `make lint` for Ruby and `make sec` for security-sensitive changes.
