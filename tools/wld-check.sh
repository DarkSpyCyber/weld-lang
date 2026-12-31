#!/bin/sh
# Run a Weld script and exit non-zero when it fails.
# Usage: tools/wld-check.sh <weld-root>/bin/wld script.wld [args...]
# wld itself exits 0 on script errors, so this looks for its error messages
# in the output. A script that prints such a line itself is also reported.
# Output appears when the script ends, so this is not for interactive use.
[ $# -ge 2 ] || { echo "usage: $0 <wld> <script> [args...]" >&2; exit 2; }
log=$(mktemp) || exit 2
trap 'rm -f "$log"' EXIT
"$@" >"$log" 2>&1
rc=$?
cat "$log"
[ "$rc" -ne 0 ] && exit "$rc"
if LC_ALL=C grep -aqE '^RUN TIME ERROR:|, line [0-9]+, in file: |(error|fail)[^,]*, line [0-9]+ *$|^can not read file ' "$log"; then
    exit 1
fi
exit 0
