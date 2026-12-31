<p align="right"><a href="README.zh-CN.md">[中文]</a> <a href="README.ja.md">[日文]</a> <a href="README.md">[英文]</a></p>

<h1 align="center"><img src="assets/logo.svg" width="80" align="middle" alt="Weld logo"> Weld <img src="assets/bee.svg" width="80" align="middle" alt="Weld bee mascot"></h1>

<p align="center"><strong>清晰、简单、自由。</strong></p>

Weld 是 2008 年写成的脚本语言，C 式语法，至今仍在生产环境使用。
动态变量是带类型的值，tbl 是 struct 式的槽位集合，程序一步一步
写、一步一步执行。没有语法糖，没有魔法：写什么，跑什么。

## 快速开始

    ./bin/wld hello.wld

    print("hello, weld")
    var a = 1 + 2 * 3
    print(a)

## 特点

- C 式语法，动态类型，tbl 兼作 struct 与 class
- C/C++ 原生扩展，API 小而稳定
- 内置 net、thread 扩展；stdlib 含 HTTP、JSON、文件
- 工具本身用 Weld 写：jet（下载器）、mkfile（扩展脚手架）、
  mld（包工具）
- 便携：解压即跑，无安装器，无依赖
- Linux（glibc 2.17+、musl 静态）与 Windows 版

## 文档

- [Manual](docs/MANUAL.md)
- [标准库参考](docs/stdlib.md)（[三语交互版 HTML](docs/stdlib.html)）

## 作者

DarkSpy
