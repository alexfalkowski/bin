.PHONY: status

BIN_ROOT ?= $(abspath $(dir $(lastword $(MAKEFILE_LIST)))../..)

USER:=$(shell $(BIN_ROOT)/build/git/user)
export BRANCH := $(shell git branch --show-current)
NEW_BRANCH:=$(subst $() ,-,$(name))
export PREFIX := $(shell $(BIN_ROOT)/build/git/prefix)

override export msg := $(value msg)
override export desc := $(value desc)
override export desc_file := $(value desc_file)
override export labels := $(value labels)

# Switch to the master branch.
master:
	@git switch master

# Pull latest changes with rebase.
pull:
	@git pull --rebase

# Fetch origin and prune stale remote-tracking refs.
fetch:
	@git fetch --prune origin

# Stage all changes (tracked + untracked).
add:
	@git add -A

# Discard local changes (hard reset + remove untracked files).
reset:
	@git reset HEAD --hard && git clean -fd

# Undo the last commit while keeping changes staged.
undo:
	@git reset HEAD~1 --soft

# Sync and initialize/update submodules.
submodule:
	@git submodule sync && git submodule update --init

# Pull latest master in each submodule.
update-submodule:
	@git submodule foreach git pull origin master

# Print the current git branch.
branch:
	@printf "bin: current branch '%s'\n" "$$BRANCH"

# Create and checkout username-random/$(branch).
checkout:
	@git switch -c "$(USER)/$(branch)"

new-branch: latest checkout
	@echo "bin: new branch '$(USER)/$(branch)'"

# Start a new feature branch (name=<branch>, runs latest first).
new-feature: branch=feat/$(NEW_BRANCH)
new-feature: new-branch

# Start a new fix branch (name=<branch>, runs latest first).
new-fix: branch=fix/$(NEW_BRANCH)
new-fix: new-branch

# Start a new build branch (name=<branch>, runs latest first).
new-build: branch=build/$(NEW_BRANCH)
new-build: new-branch

# Start a new test branch (name=<branch>, runs latest first).
new-test: branch=test/$(NEW_BRANCH)
new-test: new-branch

# Start a new docs branch (name=<branch>, runs latest first).
new-docs: branch=docs/$(NEW_BRANCH)
new-docs: new-branch

# Start a new refactor branch (name=<branch>, runs latest first).
new-refactor: branch=refactor/$(NEW_BRANCH)
new-refactor: new-branch

# Start a new release branch (name=<branch>, runs latest first).
new-release: branch=release/$(NEW_BRANCH)
new-release: new-branch

# Add a worktree on a new username-random/$(branch) branch from origin/master (set branch and worktree).
add-worktree:
	@$(BIN_ROOT)/build/git/worktree add "$(worktree)" "$(branch)" "$(USER)"

# Add a feature worktree (name=<branch>, worktree=<path>).
add-feature-worktree: branch=feat/$(NEW_BRANCH)
add-feature-worktree: add-worktree

# Add a fix worktree (name=<branch>, worktree=<path>).
add-fix-worktree: branch=fix/$(NEW_BRANCH)
add-fix-worktree: add-worktree

# Add a build worktree (name=<branch>, worktree=<path>).
add-build-worktree: branch=build/$(NEW_BRANCH)
add-build-worktree: add-worktree

# Add a test worktree (name=<branch>, worktree=<path>).
add-test-worktree: branch=test/$(NEW_BRANCH)
add-test-worktree: add-worktree

# Add a docs worktree (name=<branch>, worktree=<path>).
add-docs-worktree: branch=docs/$(NEW_BRANCH)
add-docs-worktree: add-worktree

# Add a refactor worktree (name=<branch>, worktree=<path>).
add-refactor-worktree: branch=refactor/$(NEW_BRANCH)
add-refactor-worktree: add-worktree

# Add a release worktree (name=<branch>, worktree=<path>).
add-release-worktree: branch=release/$(NEW_BRANCH)
add-release-worktree: add-worktree

# List registered worktrees.
list-worktrees:
	@$(BIN_ROOT)/build/git/worktree list

# Remove a clean worktree without deleting its branch (set worktree=<path>).
remove-worktree:
	@$(BIN_ROOT)/build/git/worktree remove "$(worktree)"

# Prune stale worktree metadata.
prune-worktrees:
	@$(BIN_ROOT)/build/git/worktree prune

# Delete the current branch.
delete:
	@git branch -D "$$BRANCH"

# Update from master and delete the current branch.
done: branch latest delete
	@printf "bin: done with branch '%s'\n" "$$BRANCH"

# Fetch remote refs, integrate the current remote branch when present, and
# rebase the current branch onto origin/master.
sync: fetch
	@$(BIN_ROOT)/build/git/sync

# Amend the last commit with staged changes (no message edit).
amend: add
	@$(BIN_ROOT)/build/git/amend --no-edit

# Amend the last commit with staged changes (edit message).
edit-amend: add
	@$(BIN_ROOT)/build/git/amend

# Commit all changes with a prefix derived from the branch (set a non-empty msg and desc or desc_file).
commit: add
	@$(BIN_ROOT)/build/git/commit

# Force-push the current branch to origin when it still matches the fetched ref.
push:
	@$(BIN_ROOT)/build/git/push

# Amend the last commit and force-push with a lease.
force: amend push

# Create a draft PR with commit-type labels (labels=<extra-labels> optional).
draft:
	@$(BIN_ROOT)/build/git/pr --draft

# Create a PR with commit-type labels (labels=<extra-labels> optional).
pr:
	@$(BIN_ROOT)/build/git/pr

# Enable auto squash-merge for the current PR.
merge:
	@gh pr merge --auto --squash

# Commit, force-push with a lease, and open a draft PR (removes supplied desc_file).
review:
	@REVIEW_MAKEFILE="$(abspath $(firstword $(MAKEFILE_LIST)))" REVIEW_MAKE="$(MAKE)" $(BIN_ROOT)/build/git/review

# Commit, force-push with a lease, open PR, and enable auto-merge.
ready: commit push pr merge

# Checkout master, pull, and update submodules.
latest: master pull submodule

# Show the working tree diff.
current:
	@git diff

# Show repository status.
status:
	@git status

# Show the last commit (patch).
last:
	@git log -p -1

# Stash current changes (staging first).
stash: add
	@git stash

# Apply and drop the latest stash.
unstash:
	@git stash pop

# Generate a repo source key (sha256 of tracked files excluding bin/ and agent wiring) into .source-key.
source-key:
	@$(BIN_ROOT)/build/git/source-key

# Purge local branches (except master).
purge-local:
	@git branch | sed 's/^[* ]*//' | grep -vx 'master' | xargs -r git branch -D

# Purge remote branches.
purge-remote:
	@git fetch --prune

# Purge local branches (except master) and remote branches.
purge: purge-local purge-remote

# Delete remote ref and local tag for version=<tag>.
delete-version:
	@git push --delete origin $(version) && git tag -d $(version)

# Configure local Git settings, optimise the index, and run git gc.
configure:
	@$(BIN_ROOT)/build/git/configure
