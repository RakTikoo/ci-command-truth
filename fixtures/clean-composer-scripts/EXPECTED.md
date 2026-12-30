# clean-composer-scripts — expected result

The workflow runs `composer run lint` and `composer run test`.
The root `composer.json` defines both scripts under `scripts`.

**Expected with a Composer resolver: 0 findings, exit 0.**
Both segments should be checked and resolve to the declared scripts.

**Verified today (no Composer resolver):** 0 findings, exit 0,
`checked` = 0. Both segments are skipped as `external-tool`.
Registration in `run_tests.py` waits for the resolver because the
clean corpus requires `checked > 0`.
