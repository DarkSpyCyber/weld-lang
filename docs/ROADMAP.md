# Roadmap (proposal)

A suggested order for making Weld comfortable for wider use.

1. Publish the interpreter source and a LICENSE.
2. Exit with a non-zero status on errors; report deep recursion instead
   of crashing.
3. Run `tests/run.sh` in CI on every release.
4. Conveniences: string escapes, `for` and `continue`, table literals as
   arguments.
5. A faster table/hash implementation and a documented memory model,
   including VM teardown.
6. A tutorial, and a package index on top of `mld`.
