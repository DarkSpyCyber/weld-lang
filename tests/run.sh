#!/bin/sh
# Usage: tests/run.sh /path/to/unpacked-weld-release [--update]
# Compares printed output, because wld exits 0 even when a script fails.
[ -x "$1/bin/wld" ] || { echo "usage: $0 <weld-root> [--update]" >&2; exit 2; }
root=$(cd "$1" && pwd)
here=$(cd "$(dirname "$0")" && pwd)
fail=0
for src in "$here"/lang/*.wld; do
    name=$(basename "$src" .wld)
    exp="$here/lang/$name.out"
    # stdlib imports are relative to the release root
    cp "$src" "$root/_test_$name.wld"
    cp "$here/../stdlib/list.wi" "$root/_list.wi"
    out=$(cd "$root" && timeout 10 ./bin/wld "_test_$name.wld" 2>&1)
    rm -f "$root/_test_$name.wld" "$root/_list.wi"
    if [ "$2" = "--update" ]; then
        printf '%s\n' "$out" > "$exp"
    elif [ "$out" = "$(cat "$exp")" ]; then
        echo "PASS $name"
    else
        echo "FAIL $name"; fail=1
    fi
done
exit $fail
