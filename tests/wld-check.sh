#!/bin/sh
# Usage: tests/wld-check.sh /path/to/unpacked-weld-release
[ -x "$1/bin/wld" ] || { echo "usage: $0 <weld-root>" >&2; exit 2; }
check="$(cd "$(dirname "$0")/.." && pwd)/tools/wld-check.sh"
wld="$(cd "$1" && pwd)/bin/wld"
tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT
fail=0
expect() { # name want source
    printf '%s\n' "$3" > "$tmp/$1.wld"
    "$check" "$wld" "$tmp/$1.wld" >/dev/null 2>&1
    got=$?
    [ "$2" = ok ] && [ $got -eq 0 ] && { echo "PASS $1"; return; }
    [ "$2" = err ] && [ $got -ne 0 ] && { echo "PASS $1"; return; }
    echo "FAIL $1 (exit $got)"; fail=1
}
expect good ok 'print("fine")'
expect undefined err 'print(nope)'
expect redeclare err 'var a = 1 var a = 2'
expect bad-var err 'var = 3'
expect bad-if err 'var a = 2 if(a == 1) { } else if(a == 2) { }'
expect brackets err 'print("open)'
expect expression err '// not a comment'
expect compound err 'var i = 0 i += 1'
expect bad-func err 'func f( { print(1)'
expect bad-table err 'tbl a = {1} tbl b = a'
expect missing-import err 'import "no-such-file.wi"'
expect crash err 'func f(n) { return f(n + 1) } f(0)'
exit $fail
