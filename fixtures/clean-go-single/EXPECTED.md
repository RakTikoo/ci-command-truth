# clean-go-single — expected result

A single-module Go repo (`go.mod`, one library package, one command at `cmd/realtool`). The workflow runs `go build ./...`, `go test ./...`, `go vet ./...` and `go run ./cmd/realtool`; every one of them resolves against this repo.

**Expected with the Go resolver: 0 findings, exit 0** (`checked` = 4;
the four Go segments resolve against this repo).

Registered in the `CLEAN` list in `run_tests.py`: the clean-corpus
test asserts zero findings, exit 0 and `checked > 0`, which the Go
resolver delivers.
