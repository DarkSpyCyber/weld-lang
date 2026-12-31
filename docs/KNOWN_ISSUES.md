# Known issues (1.0-rc-stable, linux64)

The interpreter source is not in this repository, so these are recorded
here rather than fixed.

| Issue | Reproduction | Observed |
|---|---|---|
| Failed scripts exit with status 0 | `print(undefined_name)` | error message, exit status 0 |
| Unbounded recursion crashes | `func f(n) { return f(n+1) } f(0)` | segmentation fault |
| Table literal as a direct argument | `func f(t){print(t[0])} f({1,2,3})` | "function params error" |

The first one matters most: shell scripts and CI cannot detect failure.
