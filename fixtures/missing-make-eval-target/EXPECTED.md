# missing-make-eval-target — expected result

The root `Makefile` eval-builds only the `lint` target from the
`LINT_TARGET` variable using `$(eval $(call ...))`. The workflow runs
`make lint` and then `make tests`. The undefined `tests` target is the
only planted miss.

**Expected with an eval-aware Make resolver: exactly 1 finding, exit 1,**
pointing at `make tests` in `.github/workflows/ci.yml` on line 9. The
preceding `make lint` resolves to the eval-built target and produces no
finding.

**Verified today (no eval resolver):** 2 findings, exit 1,
`missing-make-target` at `.github/workflows/ci.yml` lines 8 and 9,
because the Make parser does not evaluate `$(eval ...)` or
variable-built target names. Registration in `run_tests.py` waits for
the resolver because the missing corpus requires exactly 1 finding.
