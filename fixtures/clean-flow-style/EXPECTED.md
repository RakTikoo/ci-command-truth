# clean-flow-style — expected result

Line 9 of `.github/workflows/ci.yml` runs `npm run lint` inside a flow mapping.
The root `package.json` defines that script.

**With flow-style extraction, expect 0 findings and exit 0.**
The checker should resolve the one command to the `lint` script.

**Today the checker exits 2.** It lists the workflow as unscanned,
with 0 findings and `checked` = 0. The reason is

> contains 'run:' but no run steps could be extracted (unsupported YAML form, e.g. flow style)

Registration in `run_tests.py` waits for flow-style extraction.
