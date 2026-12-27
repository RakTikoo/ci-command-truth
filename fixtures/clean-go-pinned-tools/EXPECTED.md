# clean-go-pinned-tools — expected result

A single-module Go repo whose workflow installs version-pinned external tools (`go install honnef.co/go/tools/cmd/staticcheck@v0.5.1`, `go install golang.org/x/vuln/cmd/govulncheck@v1.1.3`) and also runs `go build -o bin/realtool ./cmd/realtool`, `go run ./cmd/realtool` and `go test -race -count=1 ./...`. Pinned installs name remote modules, not repo-local targets, so a future Go resolver must not flag them.

**Expected with the Go resolver: 0 findings, exit 0** (`checked` = 3;
the two pinned `go install` lines name remote modules and stay
skipped as `external-tool`).

Registered in the `CLEAN` list in `run_tests.py`: the clean-corpus
test asserts zero findings, exit 0 and `checked > 0`, which the Go
resolver delivers.
