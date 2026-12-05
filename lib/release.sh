#!/usr/bin/env bash
# Guard Docker publication from a CircleCI master checkout.

# Exit successfully on a superseded release, or fail if freshness cannot be verified.
# Run in the publication script's shell so neither outcome can reach Docker.
require_fresh_release() {
  if [[ "${CIRCLE_BRANCH:-}" != "master" ]]; then
    return 0
  fi

  local source_commit="${CIRCLE_SHA1:-}"
  local checkout_commit master_commit

  [[ -n "$source_commit" ]] || die "cannot verify the release source: CIRCLE_SHA1 is missing"
  checkout_commit="$(git rev-parse --verify 'HEAD^{commit}')" || die "cannot verify the release checkout for $source_commit"
  [[ "$checkout_commit" == "$source_commit" ]] || die "release checkout $checkout_commit differs from the pipeline source $source_commit"

  git fetch --no-tags --no-recurse-submodules origin +refs/heads/master:refs/remotes/origin/master ||
    die "failed to fetch origin/master while verifying release source $source_commit"
  master_commit="$(git rev-parse --verify 'refs/remotes/origin/master^{commit}')" ||
    die "cannot verify the fetched origin/master for release source $source_commit"

  if [[ "$source_commit" == "$master_commit" ]]; then
    return 0
  fi

  if git merge-base --is-ancestor "$source_commit" "$master_commit"; then
    printf 'Skipping stale Docker release for %s. origin/master is at %s.\n' "$source_commit" "$master_commit"
    exit 0
  elif [[ $? == 1 ]]; then
    die "cannot verify release source $source_commit as an ancestor of origin/master ($master_commit)"
  else
    die "failed to check ancestry of release source $source_commit against origin/master ($master_commit)"
  fi
}
