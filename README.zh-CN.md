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

## 1.0 Candidate 2

- **闭包**：`closure func name(...) { ... }`，`func` 关键字不能少。
  闭包在定义处**按拷贝捕获**外层变量，所有权转移进闭包，外层
  变量不变；兄弟闭包共享同一份捕获环境。closure 内嵌套必须写
  `closure func`，写纯 `func` 报错；纯 func 嵌套行为不变。
- **`-double` 数字**：默认保持 float32 精度（老行为）。加 `-double`
  运行（或脚本头 `WELD_CMD_LINE=-double`）开启 double 全精度，
  如 `16777216 + 1` 得 `16777217`。
- **明确报错**：`if`/`elseif`/`else`/`loop` 缺花括号、
  `var t = {...}` 表字面量等语法错误现在报行号、非零退出，
  不再静默退出。

    func make_counter()
    {
        var n = 0
        closure func inc() { n = n + 1 return n }
        return inc
    }
    var c = make_counter()
    print(c())  <!! 1 !!>
    print(c())  <!! 2 !!>


下载：[1.0 Candidate 2 release](https://github.com/DarkSpyCyber/weld-lang/releases/tag/1.0-rc-2-stable)，含 win64 / win32 / linux64 / linux32 / arm64 / arm32 六个包。

## 文档

- [Manual](docs/MANUAL.md)
- [标准库参考](docs/stdlib.md)（[三语交互版 HTML](docs/stdlib.html)）

## 作者

DarkSpy
