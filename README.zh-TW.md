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

## 1.0 Candidate 2

- **閉包**：`closure func name(...) { ... }`，`func` 關鍵字不能少。
  閉包在定義處**按拷貝捕獲**外層變數，所有權轉移進閉包，外層
  變數不變；兄弟閉包共享同一份捕獲環境。closure 內嵌套必須寫
  `closure func`，寫純 `func` 報錯；純 func 嵌套行為不變。
- **`-double` 數字**：預設保持 float32 精度（舊行為）。加 `-double`
  執行（或腳本頭 `WELD_CMD_LINE=-double`）開啟 double 全精度，
  如 `16777216 + 1` 得 `16777217`。
- **明確報錯**：`if`/`elseif`/`else`/`loop` 缺花括號、
  `var t = {...}` 表字面量等語法錯誤現在報行號、非零退出，
  不再靜默退出。

    func make_counter()
    {
        var n = 0
        closure func inc() { n = n + 1 return n }
        return inc
    }
    var c = make_counter()
    print(c())  <!! 1 !!>
    print(c())  <!! 2 !!>


下載：[1.0 Candidate 2 release](https://github.com/DarkSpyCyber/weld-lang/releases/tag/1.0-rc-2-stable)，含 win64 / win32 / linux64 / linux32 / arm64 / arm32 六個包。

## 文件

- [Manual](docs/MANUAL.md)
- [標準函式庫參考](docs/stdlib.md)（[三語互動版 HTML](docs/stdlib.html)）

## 作者

DarkSpy
