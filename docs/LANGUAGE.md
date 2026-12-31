# Weld Language Basics

Behaviour described here was checked against the `1.0-rc-stable`
linux64 release. Runnable examples live in [`tests/lang`](../tests/lang).

## Comments

    !! line comment
    <!! block
        comment !!>

`//`, `/* */`, `#` and `--` are not comments.

## Statements

Separate statements with newlines or spaces. Do not use `;`.

Declare variables before a loop. A `var` or `tbl` line that runs a
second time in the same scope is a redefinition error.

## Operators

- Arithmetic: `+ - * / %` (`7 / 2` is `3.5`)
- Logic: use the words `and`, `or`. `&&` and `||` do not work.
- There is no `+=` or `++`; write `i = i + 1`.

## Control flow

    if(i == 1) { print("one") }
    elseif(i == 2) { print("two") }
    else { print("other") }

    loop(i < 10) { i = i + 1 }

Write `elseif` as one word (`else if` is an error). `break` leaves a
loop. There is no `for`, `while` or `continue`.

## Strings

Strings use double quotes. Backslash escapes are not processed: import
`stdlib/stdlib.wi` and use `CH_LF`, `CH_TAB`, `CHQuote`.

## Tables and copying

    tbl a = {10, 20}        !! a[0] is 10
    tbl p = {"x" = 1}

There is no `p.x` syntax. Assignment and argument passing **copy** a
table, so a function returns the changed table and the caller
reassigns it:

    func bump(t) { t["x"] = 9 return t }
    p = bump(p)

To use a variable's *value* as a key after importing `stdlib.wi`,
write `t[RealValue(key)]`. A bare identifier used as a key can refer to
the variable itself rather than its value.

Weld has no class syntax. See `example/demo/life.wi` in the release for
the table-based object pattern.

## List helpers

Copy `stdlib/list.wi` into the release's `stdlib/` directory, then
`import "stdlib/list.wi"` after `stdlib.wi`: `ListAppend`, `ListRange`,
`ListSum`, `ListJoin`, `ListReverse`, `ListSort`, `ListIndexOf`, `ListSlice`. They suit small lists,
because inserting many keys into one table is slow in this engine.
