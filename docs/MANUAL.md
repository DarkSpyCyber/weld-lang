# Weld Manual

Weld is a small scripting language with C-like syntax, designed to be
clear, simple and free. A dynamic variable is a tagged value, a table
is a struct-like collection of slots, and programs read step by step
the way they execute.

## Quick start

Unpack the release and run a script:

    ./bin/wld hello.wld

or source the portable environment first:

    . ./setup.sh
    wld hello.wld

`hello.wld`:

    print("hello, weld")
    var a = 1 + 2 * 3
    print(a)

## Language basics

Variables are declared with `var` and can hold any type:

    var n = 42
    var s = "text"
    var f = 3.14

Functions:

    func add(a, b)
    {
        return a + b
    }
    print(add(2, 3))

Conditionals and loops:

    if(a > 0) { print("positive") }
    var i = 0
    loop(i < 10)
    {
        print(i)
        i = i + 1
    }

Tables hold named slots, including functions. A table can act as a
class: `init` is the constructor, `end` the destructor, state lives
in slots.

    tbl point = {}
    point["x"] = 10
    point["y"] = 20

## 1.0 Candidate 2

### Closures

    func make_counter()
    {
        var n = 0
        closure func inc() { n = n + 1 return n }
        return inc
    }
    var c1 = make_counter()
    var c2 = make_counter()
    print(c1())  <!! 1 !!>
    print(c1())  <!! 2 !!>
    print(c2())  <!! 1, a separate copy !!>

Syntax is `closure func name(...) { ... }`; the `func` keyword is
required (`closure name` is an error). A closure captures the
enclosing variables visible at its definition point **by copy**:
the values move into the closure's own environment, ownership
transfers, and outer variables are unchanged by anything the
closure does — and later outer changes are not seen inside.
Sibling closures defined in the same activation share one captured
environment (an `inc`/`dec` pair sees the same `n`); each call of
the enclosing function, and each loop iteration, takes a fresh
snapshot. Globals are not captured: a closure reads and writes
live globals like a plain func.

Inside a closure, nested functions must also be written
`closure func`; a plain `func` at any depth inside a closure is a
compile error. Pure plain-func nesting is unchanged. (A later
version may make plain `func` a closure by default; for now the
`closure` keyword is required.) See `example/closure_demo.wld`
and `example/closure_test.wld` in the package.

### `-double` numbers

Numbers keep float32 precision by default — the old behavior,
unchanged for existing scripts (`16777216 + 1` is `16777216`).
Run with `-double`, or put `WELD_CMD_LINE=-double` in the script
header, for full double precision (`16777216 + 1` is `16777217`,
byte counts and large integer keys stay exact). Old native
extensions keep working through the original float API; new
extensions can use the double API (`wld_pushdnumber` /
`wld_todnumber`).

### Clear syntax errors

Missing braces after `if`/`elseif`/`else`/`loop`/`func`,
`var t = {...}` (declare tables with `tbl t = {...}`), a bare
table literal in an expression, and truncated input now report a
clear error with the line number and exit nonzero. Nothing exits
silently, and syntax/runtime errors no longer exit with status 0.

Import the standard library at the top of a script:

    import "stdlib/stdlib.wi"
    import "stdlib/string.wi"

See [stdlib.md](stdlib.md) for the full standard library
reference (interactive trilingual version: [stdlib.html](stdlib.html)).

## Tools in this package

- `bin/wld` — the interpreter (net and thread extensions built in)
- `jet.wld` — a curl-like downloader written in Weld:
  `wld jet.wld <url> -o <file>`
- `mkfile.wld` — scaffolds a native extension project and generates
  its Makefile: `bin/wld mkfile.wld <name> c`
- `bin/mld` — the `.weld` package tool: `mld init|build|info|install`
- `setup.sh` — portable environment (sets `WELD_ROOT` and `PATH`)

## Writing a native extension

Extensions are shared libraries loaded at runtime:

    bin/wld mkfile.wld hello c
    make -f hello.mk

This creates `ext/hello/file.c`, builds `libhello.so` and installs it
where the loader finds it. A script then calls:

    var rc = wld_native_load("hello")
    hello_hello("world")

The extension exports one symbol, `weld_ext_init`, and talks to the
engine through the API table in `include/weld_ext.h`, so it needs no
host symbols. The `ext/` directory in this package contains the
reference extensions (net, thread, random, encoding) as worked
examples.

Note: the musl static build cannot load dynamic extensions
(static binaries have no dynamic loader). Use the glibc build for
extension development; the musl build is for extreme environments
where only scripts run.

## Platforms

- Linux x86_64, glibc 2.17 or newer (Ubuntu 18.04+, Debian 10+):
  the standard build, extensions supported.
- Linux x86_64, musl static: runs anywhere, scripts only.
- Windows: native build with the same layout (`setup.bat`, `mld.bat`).

## License

Weld is released by its author, DarkSpy. See the repository for
license terms.
