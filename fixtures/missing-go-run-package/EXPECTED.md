# missing-go-run-package — expected result

A single-module Go repo whose only command is `cmd/realtool`. The workflow runs `go test ./...` and `go run ./cmd/ghosttool`; **no `cmd/ghosttool` directory exists in this repo.** That is the one planted missing reference.

**Expected with the Go resolver: exactly 1 finding, exit 1**
(kind `missing-go-package`, line 12 of `.github/workflows/ci.yml`,
expected `Go package './cmd/ghosttool'`). The `go test ./...` line
on the same workflow produces no finding.

Registered in the `MISSING` map in `run_tests.py`: the
missing-corpus test asserts exactly one finding and exit 1, which
the Go resolver delivers.
