# missing-composer-script — expected result

The workflow runs `composer run lint` and then `composer run tests`.
The root `composer.json` defines only `lint`.

**Expected with a Composer resolver: exactly 1 finding, exit 1.**
The first command resolves. The only missing script is `tests`,
called on line 9 of `.github/workflows/ci.yml`.

**Verified today (no Composer resolver):** 0 findings, exit 0,
`checked` = 0. Both segments are skipped as `external-tool`.
Registration in `run_tests.py` waits for the resolver because the
missing corpus requires one finding.
