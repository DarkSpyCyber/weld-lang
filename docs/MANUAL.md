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

Comments are `!!` to end of line, or `<!! ... !!>` for blocks.

Tables hold named slots, including functions. Weld has no class syntax;
objects are built from tables. Note that assigning or passing a table
copies it. See [LANGUAGE.md](LANGUAGE.md) for details.

    tbl point = {}
    point["x"] = 10
    point["y"] = 20

Import the standard library at the top of a script:

    import "stdlib/stdlib.wi"
    import "stdlib/string.wi"

See [stdlib.html](stdlib.html) for the full standard library
reference.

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
