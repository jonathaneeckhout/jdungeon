# Tests

Automatic tests, run with [GUT](https://github.com/bitwes/Gut).
[Project setup](../docs/technical/project_setup.md#run-the-tests) explains how to run
them.

- The folders mirror the code: tests for `server/combat/` go in `tests/server/combat/`.
- File and function names start with `test_`.
- `test_boundaries.gd` checks that `client` and `server` never use each other's files,
  and that `shared` uses neither.
