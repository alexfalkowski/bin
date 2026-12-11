include $(dir $(lastword $(MAKEFILE_LIST)))_service.mak

# Lint Go, Ruby test harness, and JavaScript.
lint: go-lint ruby-lint js-lint

# Auto-fix lint issues in Go, Ruby, and JavaScript (best effort).
fix-lint: go-fix-lint ruby-fix-lint js-fix-lint

# Format Go and Ruby.
format: go-format ruby-format

# Open pprof for a captured profile under test/reports/ (set id/kind).
pprof:
	@$(BIN_ROOT)/quality/go/pprof "$${NAME}-server-$${id}-$${kind}.prof" id kind

# Update all Go modules and test/ gems.
update-all-dep: go-update-all-dep go-dep ruby-update-all-dep ruby-dep

# Run the server with test config and rebuild on Go, template, HTML, CSS, or JavaScript changes using Air.
dev:
	@$(BIN_ROOT)/build/go/dev "$${NAME}"
