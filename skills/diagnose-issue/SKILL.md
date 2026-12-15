---
name: diagnose-issue
description: >-
  Use when the user asks to diagnose what is wrong with CI, a failing build,
  current branch or PR checks, a deployment, rollout, Kubernetes runtime state,
  DigitalOcean service state, UptimeRobot monitor issue, or the most recent
  deployed/released version. Prefer Einblick for deployment application logs
  and use Kubernetes pod logs when Einblick lacks the evidence. Examples:
  "$diagnose-issue in CI", "$diagnose-issue with deployment", "why is this PR
  failing?", "what broke in the latest deploy?", or "diagnose the rollout".
---

# Diagnose Issue

Use this skill to gather read-only evidence for a concrete CI pipeline or
deployment target, identify the most likely cause, and suggest specific next
fixes. Keep the diagnosis grounded in source evidence; do not retry jobs,
redeploy, mutate clusters, change monitors, push commits, or update PRs unless
the user explicitly asks after the diagnosis.

For a generic invocation, `SCOPE` is a CI, PR, deployment, rollout, Kubernetes,
DigitalOcean, UptimeRobot, or released-version target, not necessarily a local
folder.

## Workflow

1. Identify the requested diagnosis mode.
   - Use `ci` for the latest CI pipeline on the current branch, an explicit
     CircleCI pipeline number, or an exact or uniquely resolvable abbreviated
     commit SHA.
   - Use `deployment` for the latest deployed/released version or an explicit
     version tag.
   - Ask one concise question only when the mode changes which systems may be
     queried and the request is genuinely ambiguous.
2. Read the relevant reference:
   - `references/ci.md` for CI and PR diagnosis.
   - `references/deployment.md` for deployment and runtime diagnosis.
   - `references/output.md` before writing the final answer.
3. Use `scripts/collect` as the default collection path when Ruby and `jq` are
   available; the mode references contain the exact commands and options.
   - Run it in the runtime's persistent session and wait for it to exit before
     parsing its standard output. The wrapper runs one collector process per
     attempt, validates a completed run's output, and retries once only after a
     completed run fails validation.
   - Do not retry an interruption or timeout: a session without a completed
     exit code and final output is an invocation failure, not source data. A
     completed valid JSON result may still contain unavailable source evidence;
     report that source gap rather than retrying it.
4. Collect manually only for missing evidence, a narrower user request that the
   script cannot cover, or an unavailable Ruby or `jq` command. State why the
   collector was insufficient before relying on manual evidence sources. Follow
   `references/deployment.md` when the Einblick evidence requires a historical
   lookup or Kubernetes pod logs.
5. Apply a diagnosis-before-fix checkpoint before proposing implementation:
   - Trace the failing path through existing source, configuration, logs, and
     exact dependency versions. Separate confirmed facts, causal hypotheses,
     and missing evidence; label stale data, partial windows, missing
     credentials, and collection-time Kubernetes state.
   - When multiple plausible causes remain, identify an observation that would
     distinguish them and inspect the smallest available evidence source.
   - Investigate plausible causes before concluding more instrumentation is
     needed. Unless the user explicitly requests instrumentation, propose it
     only when a specific evidence gap blocks diagnosis, stating the question
     it will answer. Distinguish diagnostic improvements from corrective fixes.
   - If the exact historical cause cannot be proven, state that limitation
     separately from any verified failure path.
6. Give fixes as ordered suggestions. Recommend the smallest change that
   addresses the demonstrated failure mechanism, and identify what evidence
   would confirm or reject each suggestion.

## Evidence Rules

- Keep collection read-only. Query APIs, `gh`, `curl`, `git log`, `kubectl get`,
  `kubectl logs`, and repository searches can provide read-only evidence.
- The collector returns selected source records unchanged. Providers and
  repositories are responsible for keeping secrets out of responses and logs.
- Prefer exact failing workflow, job, deployment, pod, monitor, version, and
  timestamp evidence over broad health summaries.
- If evidence is missing because credentials, CLIs, or mappings are unavailable,
  report that as a data gap and provide the next best local diagnostic step.
- Before treating a related or upstream repository as unavailable, check
  whether it exists as a sibling checkout (e.g. `../<repo-name>` relative to
  the current repo root) and read it locally first. If no local checkout
  exists, derive `<owner>` from the current repo's own origin remote (`git
  remote get-url origin`, taking the account/org segment) and assume sibling
  repositories share that owner unless local evidence says otherwise, then
  fall back to read-only `gh` access before concluding the evidence is
  unavailable: `gh repo clone <owner>/<repo> <scratch-dir> -- --depth 1` when
  several files need exploring, or
  `gh api repos/<owner>/<repo>/contents/<path>` to fetch one known file
  directly. Only report a cross-repo data gap after both checks fail.

## References

- Read `references/ci.md` for CI and current PR diagnosis.
- Read `references/deployment.md` for deployment, latest-version, and runtime
  diagnosis.
- Read `references/output.md` for the final response shape.
