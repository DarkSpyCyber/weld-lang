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

## Documentation

- [Manual](docs/MANUAL.md)
- [Language basics](docs/LANGUAGE.md) and [known issues](docs/KNOWN_ISSUES.md)
- [Standard library reference](docs/stdlib.md) ([interactive HTML](docs/stdlib.html))

## Author

DarkSpy
