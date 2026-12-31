<p align="right"><a href="README.zh-CN.md">[中文]</a> <a href="README.ja.md">[日文]</a> <a href="README.md">[英文]</a></p>

<h1 align="center"><img src="assets/logo.svg" width="80" align="middle" alt="Weld logo"> Weld <img src="assets/bee.svg" width="80" align="middle" alt="Weld bee mascot"></h1>

<p align="center"><strong>明快、シンプル、自由。</strong></p>

Weld は 2008 年に書かれたスクリプト言語で、C 風の構文を持ち、
現在も実務で使われています。動的変数は型付きの値、tbl は
struct のようなスロットの集合で、プログラムは書いた順に
一歩ずつ実行されます。糖衣構文も魔法もありません。
書いたものが、そのまま動きます。

## クイックスタート

    ./bin/wld hello.wld

    print("hello, weld")
    var a = 1 + 2 * 3
    print(a)

## 特徴

- C 風構文、動的型付け、tbl が struct と class を兼ねる
- 小さく安定した API で C/C++ ネイティブ拡張
- net・thread 拡張を内蔵、stdlib に HTTP・JSON・ファイル
- ツール自体も Weld 製：jet（ダウンローダ）、mkfile
  （拡張スキャフォルダ）、mld（パッケージツール）
- ポータブル：展開してすぐ実行、インストーラも依存もなし
- Linux（glibc 2.17+、musl 静的）と Windows 版

## 1.0 Candidate 2

- **クロージャ**：`closure func name(...) { ... }`、`func`
  キーワードは必須。クロージャは定義時点で外側の変数を
  **コピーで捕捉**し、所有権がクロージャへ移る。外側の変数は
  変わらず、兄弟クロージャは捕捉環境を共有する。closure 内の
  ネストは `closure func` が必須で、素の `func` はエラー。
  素の func ネストの挙動は従来どおり。
- **`-double` 数値**：既定は float32 精度（従来の挙動）。
  `-double` 付きで実行（またはスクリプト先頭の
  `WELD_CMD_LINE=-double`）すると double 全精度になり、
  `16777216 + 1` は `16777217` になる。
- **明確なエラー**：`if`/`elseif`/`else`/`loop` の波括弧不足や
  `var t = {...}` などの構文エラーは、行番号付きで報告され
  非ゼロ終了する。黙って終了することはない。

    func make_counter()
    {
        var n = 0
        closure func inc() { n = n + 1 return n }
        return inc
    }
    var c = make_counter()
    print(c())  <!! 1 !!>
    print(c())  <!! 2 !!>


ダウンロード：[1.0 Candidate 2 release](https://github.com/DarkSpyCyber/weld-lang/releases/tag/1.0-rc-2-stable)（win64 / win32 / linux64 / linux32 / arm64 / arm32）。

## ドキュメント

- [Manual](docs/MANUAL.md)
- [標準ライブラリリファレンス](docs/stdlib.md)（[三言語インタラクティブ HTML](docs/stdlib.html)）

## 作者

DarkSpy
