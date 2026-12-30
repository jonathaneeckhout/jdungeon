# Tests

Automatic tests, run with [GUT](https://github.com/bitwes/Gut).
[Project setup](../docs/technical/project_setup.md#run-the-tests) explains how to run
them.

- The folders mirror the code: tests for `server/combat/` go in `tests/server/combat/`.
- File and function names start with `test_`.
- `side_test.gd` helps tests that start a real server and clients. Each of those test files
  uses its own port.
- `test_boundaries.gd` checks that `client` and `server` never use each other's files,
  and that `shared` uses neither.
