<p align="right"><a href="README.zh-CN.md">[中文]</a> <a href="README.ja.md">[日文]</a> <a href="README.md">[英文]</a></p>

<h1 align="center"><img src="assets/logo.svg" width="80" align="middle" alt="Weld logo"> Weld <img src="assets/bee.svg" width="80" align="middle" alt="Weld bee mascot"></h1>

<p align="center"><strong>Clear. Simple. Free.</strong></p>

Weld is a small scripting language with C-like syntax, written in
2008 and used in production ever since. A dynamic variable is a
tagged value, a table is a struct-like collection of slots, and
programs read step by step the way they execute. No sugar, no magic:
what you write is what runs.

## Quick start

    ./bin/wld hello.wld

    print("hello, weld")
    var a = 1 + 2 * 3
    print(a)

## Highlights

- C-like syntax, dynamic types, tables as structs and classes
- Native extensions in C/C++ through a small stable API
- Built-in net and thread extensions; HTTP, JSON, files in stdlib
- Tools written in Weld itself: `jet` (downloader), `mkfile`
  (extension scaffolder), `mld` (package tool)
- Portable: unpack and run, no installer, no dependencies
- Linux (glibc 2.17+, musl static) and Windows builds

## 1.0 Candidate 2

- **Closures**: `closure func name(...) { ... }` — the `func` keyword is
  required. A closure captures enclosing variables **by copy** at its
  definition point; ownership moves into the closure, outer variables
  stay unchanged, and sibling closures share one captured environment.
  Inside a closure, nested functions must also be `closure func`;
  a plain `func` there is a compile error. Plain-func nesting is unchanged.
- **`-double` numbers**: numbers keep float32 precision by default
  (old behavior). Run with `-double` (or a `WELD_CMD_LINE=-double`
  script header) for full double precision, e.g. `16777216 + 1`
  gives `16777217`.
- **Clear errors**: missing braces after `if`/`elseif`/`else`/`loop`,
  `var t = {...}` table literals, and other syntax errors now report
  the line and exit nonzero instead of failing silently.

    func make_counter()
    {
        var n = 0
        closure func inc() { n = n + 1 return n }
        return inc
    }
    var c = make_counter()
    print(c())  <!! 1 !!>
    print(c())  <!! 2 !!>


Download: [1.0 Candidate 2 release](https://github.com/DarkSpyCyber/weld-lang/releases/tag/1.0-rc-2-stable) — win64 / win32 / linux64 / linux32 / arm64 / arm32 packages.

## Documentation

- [Manual](docs/MANUAL.md)
- [Standard library reference](docs/stdlib.md) ([interactive HTML](docs/stdlib.html))

## Author

DarkSpy
