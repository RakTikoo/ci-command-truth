# clean-tox-env — expected result

A Python repo driven by a `tox.ini` that defines two environments,
`lint` and `tests`. The workflow installs tox with `pip install tox`
and then runs `tox -e lint` and `tox -e tests`; both environment
names are defined in `tox.ini`.

**Expected with a tox resolver: 0 findings, exit 0.**
Both `tox -e` invocations name environments that exist in
`tox.ini`, so a resolver would check 2 segments and resolve them.
The `pip install tox` line is not a repo command and stays
`external-tool`.

**Verified today (no tox resolver exists):** the tool reports 0
findings, exit 0, `checked` = 0, with all 3 segments skipped as
`external-tool` (`pip install tox`, `tox -e lint`, `tox -e tests`).
Not registered in `run_tests.py` for that reason: the clean-corpus
test asserts `checked > 0`, which cannot hold before a tox resolver
lands.
