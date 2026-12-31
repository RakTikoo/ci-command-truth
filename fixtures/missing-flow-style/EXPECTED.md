# missing-flow-style — expected result

Line 9 of `.github/workflows/ci.yml` runs `npm run tests` inside a flow mapping.
The root `package.json` defines only `lint`, so `tests` is the single planted miss.

**With flow-style extraction, expect 1 finding and exit 1.**
The finding should identify the missing `tests` script on line 9.

**Today the checker exits 2.** It lists the workflow as unscanned,
with 0 findings and `checked` = 0. The reason is

> contains 'run:' but no run steps could be extracted (unsupported YAML form, e.g. flow style)

Registration in `run_tests.py` waits for flow-style extraction.
