# missing-tox-env — expected result

A Python repo driven by a `tox.ini` that defines only the `lint`
environment. The workflow installs tox with `pip install tox`, then
runs `tox -e lint` and `tox -e tests`; **no `tests` environment is
defined in `tox.ini`.** That is the one planted missing reference.

**Expected with a tox resolver: exactly 1 finding, exit 1,**
pointing at the `tox -e tests` line in
`.github/workflows/ci.yml`. The `tox -e lint` line resolves against
the defined environment and produces no finding, and `pip install
tox` stays `external-tool`.

**Verified today (no tox resolver exists):** the tool reports 0
findings, exit 0, `checked` = 0, with all 3 segments skipped as
`external-tool` (`pip install tox`, `tox -e lint`, `tox -e tests`).
Not registered in `run_tests.py` for that reason: the
missing-corpus test asserts exactly one finding, which cannot hold
before a tox resolver lands.
