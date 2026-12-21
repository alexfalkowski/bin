# Deployment Diagnosis

Use this reference for deploy failures, rollout issues, service runtime state,
DigitalOcean/Kubernetes evidence, UptimeRobot monitor signals, and latest
version questions.

## First Pass

Run the collector from the repository being diagnosed:

```bash
<skill-dir>/scripts/collect --mode deployment --repo <repo-path>
<skill-dir>/scripts/collect --mode deployment --version <version-tag> --repo <repo-path>
```

Deployment mode defaults to the latest local version tag. Use `--version` when
the user names a specific version. Deployment diagnosis only runs when a `.cd`
file exists at the repository root.

## Evidence Priority

1. Selected version tag and matching CircleCI pipeline when available.
2. CircleCI `deploy` job status for the selected version's pipeline.
3. Kubernetes deployment readiness, runtime image, and desired/ready replicas.
4. Pod readiness, phase, restart count, and start time.
5. Einblick application logs for the incident. Use Kubernetes container logs
   when Einblick access or coverage is insufficient.
6. UptimeRobot monitor status and monitor logs when available.
7. DigitalOcean cluster status when it explains broader platform availability.

## Application Logs

Provide `EINBLICK_API_TOKEN` in the collector's environment for Einblick
queries. The collector sends it as a bearer token. Never inspect or print its
value. If the variable is unset or blank, the collector marks Einblick
unavailable without sending a request. HTTP 401 indicates rejected credentials.

The deployment collector queries Lean production Einblick at
`https://einblick.lean-thoughts.com` for the last hour, using the repository
name as the exact OpenTelemetry `service.name`. This page describes runtime
activity around collection time. For an earlier incident or rollout, use its
known UTC bounds in the Einblick browser's **Custom** time range and confirm
the service name against the deployment configuration or service picker.

`evidence.einblick` identifies the service and requested interval and contains
the newest page of up to 20 log records across all severities. If `more_logs`
is true, narrow the interval or use `/logs` in the authorized browser to page
through results or filter by message or trace ID. Treat `effective_start_time`
or the browser's **Partial range** as incomplete coverage. Correlate timestamps,
instance or trace IDs, and pod state before attributing an error to the selected
version. For an unavailable source, check `sources.einblick.reason`.
[Einblick query documentation](https://github.com/alexfalkowski/einblick/blob/master/docs/queries.md)

If the endpoint, access, service mapping, or relevant records are unavailable,
record the specific gap and inspect the affected container with `kubectl logs`
in the verified context and namespace. Use `--timestamps` to correlate entries
with the incident, `--since-time` when the start time is known, and `--previous`
for the previous instance of a restarted container. Check Kubernetes container
state, termination reasons, and events directly for scheduling, image pulls,
probe failures, and crashes before telemetry export. An empty Einblick result
only establishes that no matching records were returned for the query.

## Diagnosis Guidance

- Do not summarize a date range by default. The unit of diagnosis is the
  selected version and its deploy/runtime evidence.
- Treat Kubernetes and pod data as collection-time state unless a historical
  metrics source is available.
- Correlate selected version, deploy job status, runtime image, pod start time,
  restart count, and monitor state before claiming causality.
- For unready deployments, prioritize rollout status, image pull failures,
  readiness/liveness probes, configuration, secrets, and recent namespace events.
- If no `.cd` file is found, report that deployment diagnosis does not apply
  instead of probing clusters broadly.

## Fix Suggestions

Order suggestions by confidence. Use an explicit confidence target from the
current request when provided; otherwise use the 95% default. State a fix as a
likely cause only when the selected target evidence meets the active threshold,
and state the actual percentage. If a lower explicit target is used, label the
result as a lower-confidence hypothesis and state the residual uncertainty;
otherwise suggest the next evidence to collect.

1. Failed deploy job or rollout fix supported by collected evidence.
2. Runtime fix supported by image mismatch, unready deployments, failing pods,
   or restarts.
3. Monitor correlation if external downtime overlaps the selected version.
4. Access or mapping remediation when credentials or service identity are
   missing.
5. Redeploy or rollback only when evidence identifies a bad version or broken
   rollout and the user has explicitly authorized write actions.
