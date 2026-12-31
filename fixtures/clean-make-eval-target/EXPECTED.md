# clean-make-eval-target — expected result

The root `Makefile` eval-builds the `lint` target from the `LINT_TARGET`
variable using `$(eval $(call ...))`. The workflow runs `make lint`.

**Expected with an eval-aware Make resolver: 0 findings, exit 0.**
`make lint` resolves to the eval-built `lint` target and `checked` = 1.

**Verified today (no eval resolver):** 1 finding, exit 1,
`missing-make-target` at `.github/workflows/ci.yml` line 8, because the
Make parser does not evaluate `$(eval ...)` or variable-built target
names. Registration in `run_tests.py` waits for the resolver because
the clean corpus requires 0 findings and `checked > 0`.
