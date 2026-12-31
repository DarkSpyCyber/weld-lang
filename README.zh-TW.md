<p align="right"><a href="README.zh-CN.md">[中文]</a> <a href="README.ja.md">[日文]</a> <a href="README.md">[英文]</a></p>

<h1 align="center"><img src="assets/logo.svg" width="80" align="middle" alt="Weld logo"> Weld <img src="assets/bee.svg" width="80" align="middle" alt="Weld bee mascot"></h1>

<p align="center"><strong>清晰、簡單、自由。</strong></p>

Weld 是 2008 年寫成的腳本語言，C 式語法，至今仍在生產環境使用。
動態變數是帶型別的值，tbl 是 struct 式的槽位集合，程式一步一步
寫、一步一步執行。沒有語法糖，沒有魔法：寫什麼，跑什麼。

## 快速開始

    ./bin/wld hello.wld

    print("hello, weld")
    var a = 1 + 2 * 3
    print(a)

## 特點

- C 式語法，動態型別，tbl 兼作 struct 與 class
- C/C++ 原生擴充，API 小而穩定
- 內建 net、thread 擴充；stdlib 含 HTTP、JSON、檔案
- 工具本身用 Weld 寫：jet（下載器）、mkfile（擴充腳手架）、
  mld（套件工具）
- 便攜：解壓即跑，無安裝器，無相依
- Linux（glibc 2.17+、musl 靜態）與 Windows 版

## 文件

- [Manual](docs/MANUAL.md)
- [標準函式庫參考](docs/stdlib.md)（[三語互動版 HTML](docs/stdlib.html)）

## 作者

DarkSpy
