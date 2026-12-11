.PHONY: vendor cov-stage cov-restore

ifeq ($(origin COVERAGE_WORKSPACE),command line)
override COVERAGE_WORKSPACE := $(value COVERAGE_WORKSPACE)
endif
override export partition := $(value partition)
override export coverage_profile := $(value coverage_profile)

BIN_ROOT ?= $(abspath $(dir $(lastword $(MAKEFILE_LIST)))../..)

NAME:=$(shell basename $(CURDIR))
MODULE:=$(shell head -n 1 go.mod | sed 's/module //')
SOURCE:=$(shell find . -name '*.go' -not -path './bin/*' -not -path './test/*' -not -path './vendor/*' -type f | sort)
PACKAGES=$(shell go list $(sort $(dir $(SOURCE))))
COVER_PACKAGES=$(shell echo $(PACKAGES) | tr ' ' ',')

export MODULE NAME COVERAGE_WORKSPACE
override export gem := $(value gem)
override export package := $(value package)
override export platform := $(value platform)
override export image_type := $(value image_type)
override export static := $(value static)
override export module := $(value module)
override export id := $(value id)
override export kind := $(value kind)
override export name := $(value name)
override export fuzztime := $(value fuzztime)

download:
	@go mod download

tidy:
	@go mod tidy

vendor:
	@go mod vendor

# Check named struct alignment with betteralign, including test files; skip anonymous structs and generated files.
# .gofa may list comma-separated packages, default ./...
field-alignment:
	@$(BIN_ROOT)/build/go/fa

# Auto-fix named struct alignment with betteralign, including test files; preserve comments.
# .gofa may list comma-separated packages, default ./...
fix-field-alignment:
	@$(BIN_ROOT)/build/go/fa -fix

# Run golangci-lint with build-tags=features. Use package=internal/foo, not ./...
golangci-lint:
	@$(BIN_ROOT)/build/go/lint run --build-tags features  --timeout 5m

# Auto-fix golangci-lint with build-tags=features. Use package=internal/foo.
fix-golangci-lint:
	@$(BIN_ROOT)/build/go/lint run --build-tags features --timeout 5m --fix

# Run betteralign (including test files) and golangci-lint (build-tags=features).
go-lint: field-alignment golangci-lint

# Auto-fix betteralign and golangci-lint issues (best effort).
go-fix-lint: fix-field-alignment fix-golangci-lint

# Lint Ruby code in test/ with RuboCop.
ruby-lint:
	@$(MAKE) -C test lint

# Auto-correct RuboCop offenses in test/ (best effort).
ruby-fix-lint:
	@$(MAKE) -C test fix-lint

# Lint JavaScript with Oxlint when installed.
js-lint:
	@"$(BIN_ROOT)/build/js/lint"

# Apply safe Oxlint fixes to JavaScript when installed.
js-fix-lint:
	@"$(BIN_ROOT)/build/js/lint" --fix

# Format Go packages (go fmt ./...).
go-format:
	@go fmt ./...

# Format Ruby in test/ (delegates to test/ Makefile).
ruby-format:
	@$(MAKE) -C test format

# List available updates for direct (non-indirect) Go modules.
go-outdated-dep:
	@go list -mod=mod -u -f '{{if (and (not (or .Main .Indirect)) .Update)}}{{.Path}} {{.Update.Version}}{{end}}' -m all

# List outdated explicit gems in test/.
ruby-outdated-dep:
	@$(MAKE) -C test outdated-dep

# List outdated Go modules and Ruby gems.
outdated-dep: go-outdated-dep ruby-outdated-dep

# Merge coverage into final.cov using .gocov regex, default test|\.pb|main\.go.
sanitize-coverage:
	@$(BIN_ROOT)/quality/go/covmerge

# Generate HTML coverage report from test/reports/final.cov.
html-coverage: sanitize-coverage
	@go tool cover -html test/reports/final.cov -o test/reports/coverage.html

# Print function coverage summary from test/reports/final.cov.
func-coverage: sanitize-coverage
	@go tool cover -func test/reports/final.cov

# Generate both HTML and function coverage reports.
coverage: html-coverage func-coverage

# Stage raw Go coverage profiles for a CI partition.
cov-stage:
	@"$(BIN_ROOT)/quality/go/covws" stage "$$COVERAGE_WORKSPACE" "$$partition" "$$coverage_profile"

# Restore partition-prefixed Go coverage profiles to test/reports/.
cov-restore:
	@"$(BIN_ROOT)/quality/go/covws" restore "$$COVERAGE_WORKSPACE"

# Remove non-coverage artifacts under test/reports/.
leave-coverage:
	@find test/reports ! -name '*.cov' -type f -exec rm -f {} +

# Upload test/reports/final.cov to Codecov (upload failures are ignored).
codecov-upload:
	@$(BIN_ROOT)/build/codecov/upload test/reports/final.cov

# Remove generated report artifacts while preserving report placeholders.
clean-reports:
	@$(BIN_ROOT)/build/shell/clean-reports test/reports

# Run cucumber features in test/ (builds the test binary first).
features: build-test
	@$(MAKE) -C test features

# Run cucumber benchmarks in test/ (builds the release binary first).
benchmarks: build
	@$(MAKE) -C test benchmarks

# Run Go tests with gotestsum (race + coverage) and write reports under test/reports/.
# Set package=internal/foo, not ./internal/foo, to test one package.
specs:
	@$(BIN_ROOT)/build/go/test "$(if $(package),,$(COVER_PACKAGES))" $(if $(package),,$(PACKAGES))

# Fuzz one Go target. Set package=internal/foo and name=FuzzName; fuzztime defaults to 10s.
fuzz:
	@$(BIN_ROOT)/build/go/fuzz

# Fetch a Go module (set module=<path>).
go-get:
	@go get "$$module"

# Update one Go module (module=<path>) and re-vendor.
go-update-dep: go-get tidy vendor

# Update all Go modules (go get -u all).
go-update-all-dep:
	@go get -u all

# Download, tidy, and vendor Go module dependencies.
go-dep: download tidy vendor

# Update a single gem in test/ (set gem=<name>).
ruby-update-dep:
	@$(MAKE) -C test gem="$${gem}" update-dep

# Install gem dependencies in test/.
ruby-dep:
	@$(MAKE) -C test dep

# Update all gems in test/.
ruby-update-all-dep:
	@$(MAKE) -C test update-all-dep

# Update bundler in test/.
ruby-update-bundler:
	@$(MAKE) -C test update-bundler

# Install Go deps and test/ Ruby deps.
dep: go-dep ruby-dep

# Remove unused gems from test/ (bundler clean).
ruby-clean-dep:
	@$(MAKE) -C test clean-dep

# Clear Go build/test/fuzz/module caches.
go-clean-dep:
	@go clean -cache -testcache -fuzzcache -modcache

# Clean Go caches and test/ Ruby deps.
clean-dep: ruby-clean-dep go-clean-dep

# Clear golangci-lint cache (no-op if golangci-lint is not installed).
clean-lint:
	@$(BIN_ROOT)/build/go/lint cache clean

# Refresh deps and caches when go.sum differs from master.
clean:
	@$(BIN_ROOT)/build/go/clean

# Run govulncheck on the module (including tests).
go-sec:
	@govulncheck -show verbose -test ./...

# Scan Docker image for platform=amd64|arm64; production no-ops without a release version file.
trivy-image:
	@$(BIN_ROOT)/build/sec/trivy-image "$${NAME}" "$${platform}" "$(or $(image_type),test)"

# Scan the repository with Trivy, excluding .ruby-lsp, bin, vendor, and test/vendor.
trivy-repo:
	@$(BIN_ROOT)/build/sec/trivy-repo

# Run security checks.
sec: go-sec trivy-repo

# Build a static-ish release binary named $(NAME).
build:
	@go build -ldflags="-s -w" -buildvcs=false -tags netgo -a -o "$${NAME}" .

# Build a test binary with -tags features and coverage instrumentation.
build-test:
	@go test -vet=off -race -mod vendor -c -tags features -covermode=atomic -coverpkg=$(COVER_PACKAGES) -o "$${NAME}" "$${MODULE}"

# Build Docker image for platform=amd64|arm64; static=0 allows native dependencies (default 1); production no-ops without a release version file.
build-docker:
	@$(BIN_ROOT)/build/docker/build "$${NAME}" "$${platform}" "$(or $(image_type),test)" "$${static:-1}"

# Build and scan the test docker image.
test-docker: build-docker trivy-image

# Push production image for platform=amd64|arm64. Skips stale CircleCI master releases.
push-docker: override image_type := production
push-docker:
	@$(BIN_ROOT)/build/docker/push "$${NAME}" "$${platform}" "$(or $(image_type),production)"

# Build, scan, and push production image; no-ops without a release version file.
release-docker: override image_type := production
release-docker: build-docker trivy-image push-docker

# Create and push multi-arch manifests. Requires both image pushes on CircleCI master.
manifest-docker:
	@$(BIN_ROOT)/build/docker/manifest "$${NAME}"

# Base64-encode test/$(kind).yaml as a single line.
encode-config:
	@$(BIN_ROOT)/build/test/encode-config

# Create server and client TLS certs under test/certs/ using mkcert.
create-certs:
	@$(BIN_ROOT)/build/sec/certs

# Generate assets/<package>.png with goda+dot; package=internal/foo, default assets/diagram.png.
create-diagram:
	@$(BIN_ROOT)/quality/go/create-diagram

# Analyse binary size with gsa (non-fatal if gsa is missing/fails).
analyse:
	@gsa "$${NAME}" || true

# Report cost statistics with scc.
cost:
	@scc --no-duplicates --no-min-gen

# Start shared docker env, cloning/updating sibling ../docker over SSH as needed.
start:
	@$(BIN_ROOT)/build/docker/env start

# Stop shared docker env, cloning/updating sibling ../docker over SSH as needed.
stop:
	@$(BIN_ROOT)/build/docker/env stop
