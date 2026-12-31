# Weld API 文档 - stdlib

> 目录: stdlib | 文件: 25 | 符号: 359 | 生成: 2026-12-30
>
> **1.0 Candidate 2**：标准库 API 不变（359 符号）。运行时新增闭包
> `closure func name(...) { ... }`（按拷贝捕获、外层不变、兄弟共享，
> closure 内嵌套必须 `closure func`）；数字默认 float32 精度，
> `-double` 开启 double 全精度；语法错误报行号并非零退出，
> 不再静默退出。详见 [MANUAL.md](MANUAL.md)。
>
> 本页为 Markdown 版，GitHub 上直接阅读；三语切换的交互版见 [stdlib.html](stdlib.html)（下载后本地打开）。

## 已扫描文件

| 文件 | 符号数 | 文件说明 |
|---|---|---|
| [args.wi](#argswi) | 7 | args.wi：命令行解析。ArgAt(0) 是第一个用户参数（在 exe 和脚本之后）。处理 -flag value 以及 ... |
| [b64.wi](#b64wi) | 6 | b64.wi：Base64Encode/Base64Decode，从 net_lib.wi 拆出，这样脚本不必 import 整个 net 库 ... |
| [bigint.wi](#bigintwi) | 5 | bigint.wi：精确的十进制字符串整数（float32 在 16MB 处到顶）。仅非负。 |
| [bytes.wi](#byteswi) | 18 | bytes.wi - WeLD 的字节级字符串工具（stdlib 补充，2026）。    WeLD 字符串是字节串，但 ... |
| [date.wi](#datewi) | 7 | date.wi：DateAddDays("2026-12-14", 1)，DateCmp(a,b) -> -1/0/1。日期是 YYYY-MM-DD 字符串。 |
| [db.wi](#dbwi) | 28 | ============================================================   db.wi - Weld 嵌入式数据库(填 oni 的 MyS ... |
| [file.wi](#filewi) | 15 | WeLD import 库     文件操作库     by DarkSpy 2008.9.10 |
| [FileTable.wi](#filetablewi) | 8 | FileTable.wi - 固定模式文件表 API（2026-12-28）。每个 File*Tbl 函数返回同一张表形 ... |
| [fmt.wi](#fmtwi) | 5 | fmt.wi：数字格式化（Weld num->str 截断小数） |
| [folder.wi](#folderwi) | 7 | folder 库 -- 基于 wld_os_listdir 的目录辅助。wld_os_listdir 的条目带尾随 "/" ... |
| [http.wi](#httpwi) | 19 | http.wi - WeLD 的 HTTP/HTTPS 客户端（stdlib 补充，2026）。Ruby Net::HTTP 风格，自包含（无 ... |
| [json.wi](#jsonwi) | 12 | json.wi：轻量字段提取，不是完整解析器。JsonGetStr(text, key) / JsonGetNum(text, key)；... |
| [net_lib.wi](#netlibwi) | 19 | net_lib.wi - WeLD 的网络编码辅助（stdlib 补充，2026）。需要先 import bytes.wi 并初 ... |
| [os.wi](#oswi) | 5 | os.wi：平台 / 引用 / 运行并捕获 |
| [stdlib.wi](#stdlibwi) | 51 | WeLD import 库     一些数学运算库     by DarkSpy 2008.11.19 |
| [string.wi](#stringwi) | 27 | string 库   DarkSpy. 08.12.12 创建    2026-12-21：快速路径包装 2026-12-21 新增的 C 原语 ... |
| [url.wi](#urlwi) | 8 | url.wi：UrlParse（表：scheme/host/port/path）、UrlDecode、UrlEncode。百分号编码以 ASCII 为主。 |
| [wstring.wi](#wstringwi) | 28 | ============================================================   wstring.wi - WString 分块字符串(数据槽  ... |
| [packages/index.wi](#packagesindexwi) | 0 |  |
| [packages/encoding/encoding.wi](#packagesencodingencodingwi) | 24 | encoding.wi -- 编码转换包（2026-12-25 更新）。      两层：     1. 原生 ext（ext/encodi ... |
| [packages/html/html.wi](#packageshtmlhtmlwi) | 17 | html.wi -- HTML / 文档辅助包（2026-12-25）。从 welddoc.wld 提取：HTML 转义（G ... |
| [packages/native/native.wi](#packagesnativenativewi) | 2 | native.wi -- "native" 示例包的脚本侧。      import 本文件会加载该包的共享 ... |
| [packages/random/random.wi](#packagesrandomrandomwi) | 3 |  |
| [packages/tunnel/tunnel.wi](#packagestunneltunnelwi) | 30 | tunnel.wi -- 隧道 / 反向代理辅助包（2026-12-25）。从 kitsutsuki.wld（啄木鸟 ...）提取 |
| [packages/zip/zip.wi](#packageszipzipwi) | 8 | zip 库 -- 外部 zip 和 unzip 工具（Info-ZIP / PKZIP 谱系）的薄 WeLD 包装。zip 是 ... |

## args.wi

args.wi：命令行解析。ArgAt(0) 是第一个用户参数（在 exe 和脚本之后）。处理 -flag value 以及 ...

<details><summary>日本語</summary>

args.wi：コマンドライン解析。ArgAt(0) は最初のユーザー引数（exe とスクリプトの後）。-flag value などを処理 ...

</details>

### ArgDefault

`变量` · args.wi:3

```weld
var ArgDefault = 1
```

1：扫描定位 .wld 脚本入口（跳过它之前的引擎开关）；0：基准固定为 2，用户参数可以是 xxx.wld

<details><summary>日本語</summary>

1：.wld スクリプト入口を走査して探す（その前のエンジンフラグを飛ばす）；0：基準は 2 に固定、ユーザー引数は xxx.wld でもよい

</details>

<details><summary>English / 原文</summary>

1: scan for .wld script entry (skip engine flags before it); 0: base fixed at 2, user args may be xxx.wld

</details>

### ArgBase

`函数` · args.wi:4

```weld
func ArgBase()
```

（本声明前无文档注释）

### ArgCount

`函数` · args.wi:30

```weld
func ArgCount()
```

（本声明前无文档注释）

### ArgAt

`函数` · args.wi:37

```weld
func ArgAt(idx)
```

（本声明前无文档注释）

### ArgHas

`函数` · args.wi:45

```weld
func ArgHas(name)
```

（本声明前无文档注释）

### ArgVal

`函数` · args.wi:71

```weld
func ArgVal(name, def)
```

（本声明前无文档注释）

### ArgPos

`函数` · args.wi:105

```weld
func ArgPos(idx)
```

（本声明前无文档注释）

## b64.wi

b64.wi：Base64Encode/Base64Decode，从 net_lib.wi 拆出，这样脚本不必 import 整个 net 库 ...

<details><summary>日本語</summary>

b64.wi：Base64Encode/Base64Decode。net_lib.wi から切り出し、スクリプトが net ライブラリ全体を import しなくて済むようにした ...

</details>

### B64Alpha

`变量` · b64.wi:7

```weld
var B64Alpha = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
```

（本声明前无文档注释）

### B64DecTbl

`表` · b64.wi:8

```weld
tbl B64DecTbl = {}
```

（本声明前无文档注释）

### B64DecReady

`变量` · b64.wi:9

```weld
var B64DecReady = 0
```

（本声明前无文档注释）

### B64Init

`函数` · b64.wi:11

```weld
func B64Init()
```

（本声明前无文档注释）

### Base64Encode

`函数` · b64.wi:24

```weld
func Base64Encode(nl_data)
```

（本声明前无文档注释）

### Base64Decode

`函数` · b64.wi:88

```weld
func Base64Decode(nl_s)
```

（本声明前无文档注释）

## bigint.wi

bigint.wi：精确的十进制字符串整数（float32 在 16MB 处到顶）。仅非负。

<details><summary>日本語</summary>

bigint.wi：正確な十進文字列整数（float32 は 16MB で頭打ち）。非負のみ。

</details>

### BigNorm

`函数` · bigint.wi:3

```weld
func BigNorm(a)
```

（本声明前无文档注释）

### BigDigit

`函数` · bigint.wi:21

```weld
func BigDigit(c)
```

（本声明前无文档注释）

### BigCmp

`函数` · bigint.wi:29

```weld
func BigCmp(a, b)
```

（本声明前无文档注释）

### BigAdd

`函数` · bigint.wi:48

```weld
func BigAdd(a, b)
```

（本声明前无文档注释）

### BigSub

`函数` · bigint.wi:68

```weld
func BigSub(a, b)
```

（本声明前无文档注释）

## bytes.wi

bytes.wi - WeLD 的字节级字符串工具（stdlib 补充，2026）。

  WeLD 字符串是字节串，但 ...

<details><summary>日本語</summary>

bytes.wi - WeLD のバイト単位文字列ツール（stdlib 補足、2026）。

  WeLD の文字列はバイト文字列だが ...

</details>

### BytesStr

`变量` · bytes.wi:38

```weld
var BytesStr = ""
```

（本声明前无文档注释）

### BytesValTbl

`表` · bytes.wi:39

```weld
tbl BytesValTbl = {}
```

（本声明前无文档注释）

### BYTES_FAST

`变量` · bytes.wi:57

```weld
var BYTES_FAST = -1
```

2026-12-21: bytes.bin is no longer required for new code.
    The engine now embeds the ord/chr pair (wld_str_byte /
    wld_str_chr, capability not semantics). BytesInitAuto()
    builds BytesStr/BytesValTbl from wld_str_chr with no
    fixture file; ByteVal/ByteChr/ByteAt/SubBytes use the
    primitives directly when they exist.
    2026-12-22: presence is auto-probed (child wld process,
    same method as string.wi) -- referencing an undefined
    function is a fatal runtime error, so an old wld.exe must
    never reach the fast calls. Probe failure falls back to
    the bytes.bin paths below, unchanged. Override: env
    BYTES_FAST=1/0 (or WELD_FAST_STR=0), or BytesSetFast(1/0)
    after import (1 also skips the probe, e.g. under -safe
    where spawn/env are not registered but primitives are).
    Note the probe runs "wld" from PATH; if PATH wld differs
    from the running exe, force with BYTES_FAST.

### BytesSetFast

`函数` · bytes.wi:59

```weld
func BytesSetFast(bw_v)
```

（本声明前无文档注释）

### BytesProbeFast

`函数` · bytes.wi:66

```weld
func BytesProbeFast()
```

1 if wld_str_chr/byte/slice exist in this exe (probed once)

### BytesInitAuto

`函数` · bytes.wi:122

```weld
func BytesInitAuto()
```

（本声明前无文档注释）

### BytesInit

`函数` · bytes.wi:145

```weld
func BytesInit(bw_path)
```

loads the fixture, fills BytesStr, RETURNS the char->value
    table (assign it to BytesValTbl). Returns -1 on failure.

### ByteVal

`函数` · bytes.wi:165

```weld
func ByteVal(bw_ch)
```

单字符字符串的数值 0..255；若不是字节字符则为 -1

<details><summary>日本語</summary>

1 文字文字列の数値 0..255；バイト文字でなければ -1

</details>

<details><summary>English / 原文</summary>

numeric value 0..255 of a 1-char string; -1 if not a byte char

</details>

### ByteChr

`函数` · bytes.wi:174

```weld
func ByteChr(bw_v)
```

字节值对应的单字符字符串；按 mod 256 回绕

<details><summary>日本語</summary>

バイト値に対応する 1 文字文字列；mod 256 で回り込む

</details>

<details><summary>English / 原文</summary>

1-char string for a byte value; wraps mod 256

</details>

### ByteAt

`函数` · bytes.wi:185

```weld
func ByteAt(bw_s, bw_i)
```

s 中下标 i 处字节的数值

<details><summary>日本語</summary>

s の添字 i にあるバイトの数値

</details>

<details><summary>English / 原文</summary>

numeric value of the byte at index i of s

</details>

### SubBytes

`函数` · bytes.wi:195

```weld
func SubBytes(bw_s, bw_start, bw_len)
```

类似 SubStr 的子串，但以 512 字符为块拼装，取大片段时不付二次方拼接代价

<details><summary>日本語</summary>

SubStr と同様の部分文字列だが 512 文字単位で組み立てるため、大きな切り取りでも二乗の連結コストを払わない

</details>

<details><summary>English / 原文</summary>

substring like SubStr but built in 512-char pieces, so taking a
    big slice does not pay the quadratic concat cost

</details>

### ByteXor

`函数` · bytes.wi:225

```weld
func ByteXor(bw_a, bw_b)
```

两个字节值（0..255）的按位异或，用位分解实现——语言没有 ^ 运算符

<details><summary>日本語</summary>

2 つのバイト値（0..255）のビット単位 XOR。ビット分解で実装——言語に ^ 演算子はない

</details>

<details><summary>English / 原文</summary>

bitwise XOR of two byte values (0..255), by bit decomposition -
    the language has no ^ operator

</details>

### BytesToHex

`函数` · bytes.wi:247

```weld
func BytesToHex(bw_s)
```

（本声明前无文档注释）

### HexDigitVal

`函数` · bytes.wi:269

```weld
func HexDigitVal(bw_ch)
```

（本声明前无文档注释）

### HexToBytes

`函数` · bytes.wi:279

```weld
func HexToBytes(bw_s)
```

（本声明前无文档注释）

### CipherSeed

`函数` · bytes.wi:311

```weld
func CipherSeed(bw_key)
```

Stream cipher: the state is one number. CipherSeed(key) derives
  the start state from the key bytes. CipherEncChunk(state, data)
  returns a table { "d" = transformed data, "s" = new state };
  thread the state through calls and chunked feeding matches
  whole-message feeding. The byte loop is inlined on purpose -
  per-byte user-function calls are far too slow on this engine.

### CipherEncChunk

`函数` · bytes.wi:331

```weld
func CipherEncChunk(bw_state, bw_data)
```

（本声明前无文档注释）

### CipherDecChunk

`函数` · bytes.wi:371

```weld
func CipherDecChunk(bw_state, bw_data)
```

（本声明前无文档注释）

## date.wi

date.wi：DateAddDays("2026-12-14", 1)，DateCmp(a,b) -> -1/0/1。日期是 YYYY-MM-DD 字符串。

<details><summary>日本語</summary>

date.wi：DateAddDays("2026-12-14", 1)、DateCmp(a,b) -> -1/0/1。日付は YYYY-MM-DD 文字列。

</details>

### DateNum

`函数` · date.wi:3

```weld
func DateNum(s, a, len)
```

（本声明前无文档注释）

### DateIsLeap

`函数` · date.wi:10

```weld
func DateIsLeap(y)
```

（本声明前无文档注释）

### DateMonthDays

`函数` · date.wi:17

```weld
func DateMonthDays(y, m)
```

（本声明前无文档注释）

### DatePad2

`函数` · date.wi:27

```weld
func DatePad2(n)
```

（本声明前无文档注释）

### DateFmtY

`函数` · date.wi:33

```weld
func DateFmtY(y)
```

（本声明前无文档注释）

### DateAddDays

`函数` · date.wi:42

```weld
func DateAddDays(date, n)
```

（本声明前无文档注释）

### DateCmp

`函数` · date.wi:62

```weld
func DateCmp(a, b)
```

（本声明前无文档注释）

## db.wi

============================================================
  db.wi - Weld 嵌入式数据库(填 oni 的 MyS ...

<details><summary>日本語</summary>

============================================================
  db.wi - Weld 組み込みデータベース（oni の MyS ...

</details>

### DB_PATH

`变量` · db.wi:20

```weld
var DB_PATH = ""
```

（本声明前无文档注释）

### DB_COLS

`表` · db.wi:21

```weld
tbl DB_COLS = {}
```

（本声明前无文档注释）

### DB_AUTO

`表` · db.wi:22

```weld
tbl DB_AUTO = {}
```

（本声明前无文档注释）

### DB_NEXT

`表` · db.wi:23

```weld
tbl DB_NEXT = {}
```

（本声明前无文档注释）

### DB_ROWS

`表` · db.wi:24

```weld
tbl DB_ROWS = {}
```

（本声明前无文档注释）

### CNum2

`函数` · db.wi:26

```weld
func CNum2(s)
```

（本声明前无文档注释）

### DbStr

`函数` · db.wi:40

```weld
func DbStr(v)
```

（本声明前无文档注释）

### DB_B64

`变量` · db.wi:49

```weld
var DB_B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
```

（本声明前无文档注释）

### DbB64Enc

`函数` · db.wi:50

```weld
func DbB64Enc(data)
```

（本声明前无文档注释）

### DbB64Val

`函数` · db.wi:80

```weld
func DbB64Val(ch)
```

（本声明前无文档注释）

### DbB64Dec

`函数` · db.wi:91

```weld
func DbB64Dec(data)
```

（本声明前无文档注释）

### DbEmpty

`函数` · db.wi:114

```weld
func DbEmpty()
```

（本声明前无文档注释）

### DbHas

`函数` · db.wi:119

```weld
func DbHas(row, key)
```

（本声明前无文档注释）

### DbGet

`函数` · db.wi:130

```weld
func DbGet(row, key)
```

（本声明前无文档注释）

### DbEncodeRow

`函数` · db.wi:143

```weld
func DbEncodeRow(name, row)
```

内部: 行 tbl 编码成字符串(列顺序 tab+base64)

### DbDecodeRow

`函数` · db.wi:163

```weld
func DbDecodeRow(name, text)
```

内部: 字符串解码成行 tbl

<details><summary>日本語</summary>

内部：文字列を行 tbl に復号

</details>

### DbOpen

`函数` · db.wi:189

```weld
func DbOpen(zzfile)
```

打开数据库: 存在则加载, 不存在新建

<details><summary>日本語</summary>

データベースを開く：存在すれば読み込み、なければ新規作成

</details>

### DbLoadText

`函数` · db.wi:209

```weld
func DbLoadText(text)
```

内部: 落盘格式解析

<details><summary>日本語</summary>

内部：保存形式の解析

</details>

### DbSave

`函数` · db.wi:260

```weld
func DbSave()
```

落盘: tab 分隔+base64, 临时文件 rename 原子替换

<details><summary>日本語</summary>

保存：tab 区切り+base64、一時ファイルを rename して原子的に置換

</details>

### DbCreateTable

`函数` · db.wi:296

```weld
func DbCreateTable(name, cols_csv)
```

建表: id=index 为自增列

<details><summary>日本語</summary>

テーブル作成：id=index は自動増分列

</details>

### DbMatch

`函数` · db.wi:330

```weld
func DbMatch(row, cond)
```

内部: 行匹配条件

<details><summary>日本語</summary>

内部：行の条件マッチ

</details>

### DbInsert

`函数` · db.wi:346

```weld
func DbInsert(name, row)
```

插入一行, 返回自增 id

<details><summary>日本語</summary>

1 行挿入し、自動増分 id を返す

</details>

### DbSelect

`函数` · db.wi:366

```weld
func DbSelect(name, cond)
```

查询, cond 空 tbl 返回全表

<details><summary>日本語</summary>

検索。cond が空 tbl なら全表を返す

</details>

### DbUpdate

`函数` · db.wi:390

```weld
func DbUpdate(name, cond, set_tbl)
```

更新匹配行, 返回行数

<details><summary>日本語</summary>

マッチした行を更新し、行数を返す

</details>

### DbDelete

`函数` · db.wi:422

```weld
func DbDelete(name, cond)
```

删除匹配行, 返回行数

<details><summary>日本語</summary>

マッチした行を削除し、行数を返す

</details>

### DbJoin

`函数` · db.wi:454

```weld
func DbJoin(left_name, right_name, left_key, right_key)
```

交叉查询 JOIN, 右表列加 r_ 前缀

<details><summary>日本語</summary>

クロス検索 JOIN。右テーブルの列に r_ 接頭辞を付ける

</details>

### DbSqlEscape

`函数` · db.wi:507

```weld
func DbSqlEscape(s)
```

（本声明前无文档注释）

### DbExportMysql

`函数` · db.wi:513

```weld
func DbExportMysql(out_file)
```

导出 MySQL SQL 转储, mysql < dump.sql 导入

## file.wi

WeLD import 库
    文件操作库
    by DarkSpy 2008.9.10

<details><summary>日本語</summary>

WeLD import ライブラリ
    ファイル操作ライブラリ
    by DarkSpy 2008.9.10

</details>

### FileBuffer

`变量` · file.wi:6

```weld
var FileBuffer
```

（本声明前无文档注释）

### FileIsOpen

`函数` · file.wi:8

```weld
func FileIsOpen(file_table)
```

（本声明前无文档注释）

### FileRead

`函数` · file.wi:14

```weld
func FileRead(filename)
```

（本声明前无文档注释）

### FileWrite

`函数` · file.wi:28

```weld
func FileWrite(filename, str)
```

（本声明前无文档注释）

### {{GBK:B6C1C8A1CEC4BCFE}}

`函数` · file.wi:35

```weld
func {{GBK:B6C1C8A1CEC4BCFE}}({{GBK:CEC4BCFEC3FB}})
```

for chinese character user

<details><summary>源码</summary>

```weld
func {{GBK:B6C1C8A1CEC4BCFE}}({{GBK:CEC4BCFEC3FB}}) !! for chinese character user
```

</details>

### д{{GBK:C8EBCEC4BCFE}}

`函数` · file.wi:40

```weld
func д{{GBK:C8EBCEC4BCFE}}({{GBK:CEC4BCFEC3FB}}, {{GBK:CEC4BCFEC4DAC8DD}})
```

供中文字符用户使用

<details><summary>日本語</summary>

中国語文字ユーザー向け

</details>

<details><summary>English / 原文</summary>

for chinese character user

</details>

<details><summary>源码</summary>

```weld
func д{{GBK:C8EBCEC4BCFE}}({{GBK:CEC4BCFEC3FB}}, {{GBK:CEC4BCFEC4DAC8DD}}) !! for chinese character user
```

</details>

### FileExists

`函数` · file.wi:48

```weld
func FileExists(path)
```

2026 年新增：FileExists / FileSizeStr / FileMtime / DiskFree。大小是精确的十进制字符串（float32 在 16MB 处到顶）。

<details><summary>日本語</summary>

2026 年追加：FileExists / FileSizeStr / FileMtime / DiskFree。サイズは正確な十進文字列（float32 は 16MB で頭打ち）。

</details>

<details><summary>English / 原文</summary>

2026 additions: FileExists / FileSizeStr / FileMtime / DiskFree.
    Sizes are exact decimal strings (float32 stops at 16MB).

</details>

### FileShellOut

`函数` · file.wi:58

```weld
func FileShellOut(cmd)
```

（本声明前无文档注释）

### FileSizeStr

`函数` · file.wi:84

```weld
func FileSizeStr(path)
```

（本声明前无文档注释）

### FileMtime

`函数` · file.wi:96

```weld
func FileMtime(path)
```

（本声明前无文档注释）

### DiskFree

`函数` · file.wi:106

```weld
func DiskFree(path)
```

（本声明前无文档注释）

### FileReadRange

`函数` · file.wi:147

```weld
func FileReadRange(path, offset_str, length)
```

2026-12-20 additions: range read / append / delete / rename.
    FileReadRange mirrors FileRead: content lands in FileBuffer,
    return value is bytes actually read, -1 on failure. offset_str
    is a decimal STRING (float32 numbers stop being exact past
    16MB; a video seek offset is GB-scale). length caps at 8MB
    in the engine; page through for more.

### FileAppend

`函数` · file.wi:161

```weld
func FileAppend(path, str)
```

（本声明前无文档注释）

### FileDelete

`函数` · file.wi:167

```weld
func FileDelete(path)
```

（本声明前无文档注释）

### FileRename

`函数` · file.wi:171

```weld
func FileRename(old_path, new_path)
```

（本声明前无文档注释）

## FileTable.wi

FileTable.wi - 固定模式文件表 API（2026-12-28）。每个 File*Tbl 函数返回同一张表形 ...

<details><summary>日本語</summary>

FileTable.wi - 固定スキーマのファイルテーブル API（2026-12-28）。File*Tbl 関数はすべて同じテーブル形を返す ...

</details>

### FileTableNew

`函数` · FileTable.wi:24

```weld
func FileTableNew()
```

（本声明前无文档注释）

### FileReadTbl

`函数` · FileTable.wi:37

```weld
func FileReadTbl(filename)
```

（本声明前无文档注释）

### FileReadRangeTbl

`函数` · FileTable.wi:63

```weld
func FileReadRangeTbl(path, offset_str, length)
```

（本声明前无文档注释）

### FileWriteTbl

`函数` · FileTable.wi:90

```weld
func FileWriteTbl(filename, str)
```

（本声明前无文档注释）

### FileAppendTbl

`函数` · FileTable.wi:109

```weld
func FileAppendTbl(path, str)
```

（本声明前无文档注释）

### FileDeleteTbl

`函数` · FileTable.wi:128

```weld
func FileDeleteTbl(path)
```

（本声明前无文档注释）

### FileRenameTbl

`函数` · FileTable.wi:143

```weld
func FileRenameTbl(old_path, new_path)
```

（本声明前无文档注释）

### FileStatTbl

`函数` · FileTable.wi:158

```weld
func FileStatTbl(path)
```

（本声明前无文档注释）

## fmt.wi

fmt.wi：数字格式化（Weld num->str 截断小数）

<details><summary>日本語</summary>

fmt.wi：数値の整形（Weld の num->str は小数を切り捨てる）

</details>

### FmtInt

`函数` · fmt.wi:2

```weld
func FmtInt(n)
```

（本声明前无文档注释）

### FmtFloat

`函数` · fmt.wi:23

```weld
func FmtFloat(x, dec)
```

（本声明前无文档注释）

### FmtBytes

`函数` · fmt.wi:46

```weld
func FmtBytes(n)
```

（本声明前无文档注释）

### FmtEta

`函数` · fmt.wi:54

```weld
func FmtEta(sec)
```

（本声明前无文档注释）

### FmtPercent

`函数` · fmt.wi:73

```weld
func FmtPercent(part, total)
```

（本声明前无文档注释）

## folder.wi

folder 库 -- 基于 wld_os_listdir 的目录辅助。wld_os_listdir 的条目带尾随 "/" ...

<details><summary>日本語</summary>

folder ライブラリ -- wld_os_listdir 上のディレクトリ補助。wld_os_listdir の項目には末尾 "/" が付く ...

</details>

### FolderList

`函数` · folder.wi:9

```weld
func FolderList(path)
```

（本声明前无文档注释）

### FolderExists

`函数` · folder.wi:14

```weld
func FolderExists(path)
```

（本声明前无文档注释）

### FolderFiles

`函数` · folder.wi:21

```weld
func FolderFiles(path)
```

（本声明前无文档注释）

### _FolderStripSlash

`函数` · folder.wi:43

```weld
func _FolderStripSlash(name)
```

（本声明前无文档注释）

### FolderDirs

`函数` · folder.wi:56

```weld
func FolderDirs(path)
```

（本声明前无文档注释）

### _FolderWalkInto

`函数` · folder.wi:78

```weld
func _FolderWalkInto(base, rel, acc)
```

（本声明前无文档注释）

### FolderWalk

`函数` · folder.wi:108

```weld
func FolderWalk(path)
```

every entry under path, relative to path, directories with a
    trailing "/", in OS listing order per directory

## http.wi

http.wi - WeLD 的 HTTP/HTTPS 客户端（stdlib 补充，2026）。Ruby Net::HTTP 风格，自包含（无 ...

<details><summary>日本語</summary>

http.wi - WeLD 用 HTTP/HTTPS クライアント（stdlib 補足、2026）。Ruby Net::HTTP 方式、自己完結（... なし）

</details>

### HttpTimeoutMs

`变量` · http.wi:34

```weld
var HttpTimeoutMs = 15000
```

（本声明前无文档注释）

### HttpSetTimeout

`函数` · http.wi:36

```weld
func HttpSetTimeout(hp_ms)
```

（本声明前无文档注释）

### HttpCr

`函数` · http.wi:42

```weld
func HttpCr()
```

（本声明前无文档注释）

### HttpLf

`函数` · http.wi:47

```weld
func HttpLf()
```

（本声明前无文档注释）

### HttpCrlf

`函数` · http.wi:53

```weld
func HttpCrlf()
```

（本声明前无文档注释）

### HttpFind

`函数` · http.wi:62

```weld
func HttpFind(hp_s, hp_sub, hp_from)
```

find sub in s from pos, -1 if absent (hp_ locals, no clobber)

### HttpSub

`函数` · http.wi:91

```weld
func HttpSub(hp_s, hp_a, hp_b)
```

（本声明前无文档注释）

### HttpLowerCh

`函数` · http.wi:106

```weld
func HttpLowerCh(hp_c)
```

（本声明前无文档注释）

### HttpHeaderVal

`函数` · http.wi:123

```weld
func HttpHeaderVal(hp_headers, hp_name)
```

case-insensitive header value lookup in raw header block;
    returns "" when absent. hp_name given lower-case, with colon.

### HttpParseUrl

`函数` · http.wi:198

```weld
func HttpParseUrl(hp_url)
```

把 url 解析成表 scheme/host/port/path

<details><summary>日本語</summary>

url を scheme/host/port/path のテーブルに解析

</details>

<details><summary>English / 原文</summary>

parse url into table scheme/host/port/path

</details>

### HttpResolve

`函数` · http.wi:246

```weld
func HttpResolve(hp_url, hp_loc)
```

相对于当前 url 解析重定向 Location

<details><summary>日本語</summary>

現在の url に対してリダイレクト Location を解決

</details>

<details><summary>English / 原文</summary>

resolve a redirect Location against the current url

</details>

### HttpHexVal

`函数` · http.wi:277

```weld
func HttpHexVal(hp_c)
```

（本声明前无文档注释）

### HttpDechunk

`函数` · http.wi:296

```weld
func HttpDechunk(hp_s)
```

decode a complete chunked body; returns decoded string

### HttpOnce

`函数` · http.wi:350

```weld
func HttpOnce(hp_method, hp_url, hp_body, hp_headers)
```

单次请求，不跟随重定向（内部）

<details><summary>日本語</summary>

1 回のリクエスト、リダイレクト追随なし（内部）

</details>

<details><summary>English / 原文</summary>

one request, no redirect following (internal)

</details>

### HttpRequest

`函数` · http.wi:498

```weld
func HttpRequest(hp_method, hp_url, hp_body, hp_headers)
```

带重定向跟随的完整请求（最多 5 次）

<details><summary>日本語</summary>

リダイレクト追随付きの完全なリクエスト（最大 5 回）

</details>

<details><summary>English / 原文</summary>

full request with redirect following (max 5)

</details>

### HttpGet

`函数` · http.wi:533

```weld
func HttpGet(hp_url)
```

（本声明前无文档注释）

### HttpPost

`函数` · http.wi:540

```weld
func HttpPost(hp_url, hp_body, hp_ctype)
```

hp_ctype may be "" for application/x-www-form-urlencoded

### NetTransfer

`函数` · http.wi:564

```weld
func NetTransfer(hp_handle)
```

NetTransfer / NetAdopt（2026-12-30）：把一个 socket 句柄交给另一个 VM（worker 线程）。Net 句柄是每个 VM 独有的，所以 worker 不能使用主 VM accept 的句柄；transfer 把 socket 移入全局待处理表，adopt 把它认领进 worker VM，之后 worker 自己持有 client+backend（非阻塞 recv/send 直到超时，不再有 slice pump 回主线程）。

    var tid = NetTransfer(client_handle)  !! main: loses handle
    !! send tid to worker (thread message), then in worker:
    var cli = NetAdopt(tid)               !! worker local handle

NetTransfer(handle) -> transfer id，句柄坏时为 -1。NetAdopt(tid) -> 本地句柄，未知/已被认领时为 -1。需要 net ext 带 wld_net_transfer/adopt 的 wld 构建；在旧构建上调用它们是缺失函数错误。

<details><summary>日本語</summary>

NetTransfer / NetAdopt（2026-12-30）：socket ハンドルを別の VM（worker スレッド）に渡す。Net ハンドルは VM ごとなので、worker は主 VM が accept したハンドルを使えない；transfer は socket をグローバルな保留テーブルへ移し、adopt がそれを worker VM へ引き取る。以後 worker 自身が client+backend を保持する（タイムアウトまで非ブロッキング recv/send、主スレッドへの slice pump はなし）。

    var tid = NetTransfer(client_handle)  !! main: loses handle
    !! send tid to worker (thread message), then in worker:
    var cli = NetAdopt(tid)               !! worker local handle

NetTransfer(handle) -> transfer id、不正なハンドルでは -1。NetAdopt(tid) -> ローカルハンドル、未知/取得済みでは -1。net ext に wld_net_transfer/adopt を持つ wld ビルドが必要；古いビルドで呼ぶと関数欠落エラーになる。

</details>

<details><summary>English / 原文</summary>

NetTransfer / NetAdopt (2026-12-30): hand a socket handle to
    another VM (worker thread). Net handles are per-VM, so a worker
    cannot use a handle the main VM accepted; transfer moves the
    socket into a global pending table and adopt claims it into the
    worker VM, which then holds client+backend itself (nonblocking
    recv/send until timeout, no slice pump back to main thread).

        var tid = NetTransfer(client_handle)  !! main: loses handle
        !! send tid to worker (thread message), then in worker:
        var cli = NetAdopt(tid)               !! worker local handle

    NetTransfer(handle) -> transfer id, or -1 on bad handle.
    NetAdopt(tid) -> local handle, or -1 unknown/already claimed.
    Needs a wld build whose net ext has wld_net_transfer/adopt;
    on older builds calling these is a missing-function error.

</details>

### NetAdopt

`函数` · http.wi:569

```weld
func NetAdopt(hp_tid)
```

（本声明前无文档注释）

## json.wi

json.wi：轻量字段提取，不是完整解析器。JsonGetStr(text, key) / JsonGetNum(text, key)；...

<details><summary>日本語</summary>

json.wi：軽量なフィールド抽出で、完全なパーサーではない。JsonGetStr(text, key) / JsonGetNum(text, key)；...

</details>

### JsonFind

`函数` · json.wi:4

```weld
func JsonFind(text, sub, from)
```

（本声明前无文档注释）

### JsonValuePos

`函数` · json.wi:29

```weld
func JsonValuePos(text, key)
```

（本声明前无文档注释）

### JsonGetStr

`函数` · json.wi:62

```weld
func JsonGetStr(text, key)
```

（本声明前无文档注释）

### JsonGetNum

`函数` · json.wi:101

```weld
func JsonGetNum(text, key)
```

（本声明前无文档注释）

### JSON_NULL

`变量` · json.wi:141

```weld
var JSON_NULL = "__WELD_JSON_NULL__"
```

2026-12-21: full JSON parse/gen wrapping the C primitives
    wld_json_parse/wld_json_gen (capability, Candidate 1.0).
    Mapping: object = string-key table, array = 0-based
    number-key table, true = 1, false = 0, null = JSON_NULL
    sentinel (read it back with JsonIsNull(RealValue(t[key]))).
    JsonParse returns JSON_NULL and sets JSON_ERR = 1
    on bad input. 2026-12-22: presence is auto-probed (child
    wld process, same method as string.wi/bytes.wi) -- an old
    wld.exe falls back to JSON_ERR instead of crashing on the
    missing functions; JsonGetStr/JsonGetNum above still work.
    Override: env JSON_FAST=1/0 (or WELD_FAST_STR=0), or
    JsonSetFast(1/0) after import. Probe runs "wld" from PATH;
    if that differs from the running exe, force with JSON_FAST.

### JSON_ERR

`变量` · json.wi:142

```weld
var JSON_ERR = 0
```

（本声明前无文档注释）

### JSON_FAST

`变量` · json.wi:143

```weld
var JSON_FAST = -1
```

（本声明前无文档注释）

### JsonSetFast

`函数` · json.wi:144

```weld
func JsonSetFast(v)
```

（本声明前无文档注释）

### JsonProbeFast

`函数` · json.wi:149

```weld
func JsonProbeFast()
```

（本声明前无文档注释）

### JsonIsNull

`函数` · json.wi:203

```weld
func JsonIsNull(v)
```

（本声明前无文档注释）

### JsonParse

`函数` · json.wi:208

```weld
func JsonParse(text)
```

（本声明前无文档注释）

### JsonGen

`函数` · json.wi:216

```weld
func JsonGen(v)
```

（本声明前无文档注释）

## net_lib.wi

net_lib.wi - WeLD 的网络编码辅助（stdlib 补充，2026）。需要先 import bytes.wi 并初 ...

<details><summary>日本語</summary>

net_lib.wi - WeLD 用ネットワーク符号化補助（stdlib 補足、2026）。bytes.wi の import と初期化が必要 ...

</details>

### B64Alpha

`变量` · net_lib.wi:22

```weld
var B64Alpha = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
```

（本声明前无文档注释）

### B64DecTbl

`表` · net_lib.wi:23

```weld
tbl B64DecTbl = {}
```

（本声明前无文档注释）

### B64DecReady

`变量` · net_lib.wi:24

```weld
var B64DecReady = 0
```

（本声明前无文档注释）

### B64Init

`函数` · net_lib.wi:26

```weld
func B64Init()
```

（本声明前无文档注释）

### Base64Encode

`函数` · net_lib.wi:39

```weld
func Base64Encode(nl_data)
```

（本声明前无文档注释）

### Base64Decode

`函数` · net_lib.wi:103

```weld
func Base64Decode(nl_s)
```

（本声明前无文档注释）

### BitAnd16

`函数` · net_lib.wi:164

```weld
func BitAnd16(nl_a, nl_b)
```

---- SHA1 ----

### BitOr16

`函数` · net_lib.wi:186

```weld
func BitOr16(nl_a, nl_b)
```

（本声明前无文档注释）

### BitXor16

`函数` · net_lib.wi:208

```weld
func BitXor16(nl_a, nl_b)
```

（本声明前无文档注释）

### RotLHi

`函数` · net_lib.wi:232

```weld
func RotLHi(nl_h, nl_l, nl_n)
```

rotate-left of the 32-bit word (hi, lo) by n; two functions
    return the new hi and the new lo

### RotLLo

`函数` · net_lib.wi:267

```weld
func RotLLo(nl_h, nl_l, nl_n)
```

（本声明前无文档注释）

### Add32

`函数` · net_lib.wi:303

```weld
func Add32(nl_ah, nl_al, nl_bh, nl_bl)
```

(ah, al) + (bh, bl) mod 2^32, returned as a table {0=hi, 1=lo}

### SHA1

`函数` · net_lib.wi:313

```weld
func SHA1(nl_data)
```

（本声明前无文档注释）

### SHA1Hex

`函数` · net_lib.wi:614

```weld
func SHA1Hex(nl_data)
```

（本声明前无文档注释）

### WsAcceptKey

`函数` · net_lib.wi:622

```weld
func WsAcceptKey(nl_key)
```

Sec-WebSocket-Accept for a client key (RFC 6455)

### WsPackFrame

`函数` · net_lib.wi:636

```weld
func WsPackFrame(nl_data, nl_masked)
```

打包一帧二进制帧。掩码帧使用全零掩码键，所以 payload 原样发出（本库的接收侧、以及 kasura 的接收侧，都接受这样）。

<details><summary>日本語</summary>

バイナリフレームを 1 つ詰める。マスク付きフレームはゼロのマスク鍵を使うため payload はそのまま出ていく（本ライブラリの受信側も kasura の受信側もそれを受け付ける）。

</details>

<details><summary>English / 原文</summary>

pack one binary frame. Masked frames use a zero mask key, so
    the payload goes out unchanged (the receiving side of this
    library, and kasura's, accepts that).

</details>

### WsPopFrame

`函数` · net_lib.wi:703

```weld
func WsPopFrame(nl_buf)
```

从接收缓冲区前端弹出一个帧。返回表 { "ok" = 1/0, "p" = payload（已去掩码）, "b" = 剩余缓冲区 }。ok = 0 表示“需要更多字节”（或缓冲区为空）；缓冲区原样返回。

<details><summary>日本語</summary>

受信バッファの先頭からフレームを 1 つ取り出す。テーブル { "ok" = 1/0, "p" = payload（マスク解除済み）, "b" = 残りのバッファ } を返す。ok = 0 は「もっとバイトが必要」（または空バッファ）の意味；バッファはそのまま返る。

</details>

<details><summary>English / 原文</summary>

pop one frame from the front of a receive buffer.
    Returns a table { "ok" = 1/0, "p" = payload (unmasked),
    "b" = remaining buffer }. ok = 0 means "need more bytes"
    (or an empty buffer); the buffer is returned unchanged.

</details>

### NetTransfer

`函数` · net_lib.wi:837

```weld
func NetTransfer(nl_handle)
```

NetTransfer / NetAdopt（2026-12-30）：把一个 socket 句柄交给另一个 VM（worker 线程）。Net 句柄是每个 VM 独有的，所以 worker 不能使用主 VM accept 的句柄；transfer 把 socket 移入全局待处理表，adopt 把它认领进 worker VM，之后 worker 自己持有 client+backend（非阻塞 recv/send 直到超时，不再有 slice pump 回主线程）。

    var tid = NetTransfer(client_handle)  !! main: loses handle
    !! send tid to worker (thread message), then in worker:
    var cli = NetAdopt(tid)               !! worker local handle

NetTransfer(handle) -> transfer id，句柄坏时为 -1。NetAdopt(tid) -> 本地句柄，未知/已被认领时为 -1。需要 net ext 带 wld_net_transfer/adopt 的 wld 构建；在旧构建上调用它们是缺失函数错误。

<details><summary>日本語</summary>

NetTransfer / NetAdopt（2026-12-30）：socket ハンドルを別の VM（worker スレッド）に渡す。Net ハンドルは VM ごとなので、worker は主 VM が accept したハンドルを使えない；transfer は socket をグローバルな保留テーブルへ移し、adopt がそれを worker VM へ引き取る。以後 worker 自身が client+backend を保持する（タイムアウトまで非ブロッキング recv/send、主スレッドへの slice pump はなし）。

    var tid = NetTransfer(client_handle)  !! main: loses handle
    !! send tid to worker (thread message), then in worker:
    var cli = NetAdopt(tid)               !! worker local handle

NetTransfer(handle) -> transfer id、不正なハンドルでは -1。NetAdopt(tid) -> ローカルハンドル、未知/取得済みでは -1。net ext に wld_net_transfer/adopt を持つ wld ビルドが必要；古いビルドで呼ぶと関数欠落エラーになる。

</details>

<details><summary>English / 原文</summary>

NetTransfer / NetAdopt (2026-12-30): hand a socket handle to
    another VM (worker thread). Net handles are per-VM, so a worker
    cannot use a handle the main VM accepted; transfer moves the
    socket into a global pending table and adopt claims it into the
    worker VM, which then holds client+backend itself (nonblocking
    recv/send until timeout, no slice pump back to main thread).

        var tid = NetTransfer(client_handle)  !! main: loses handle
        !! send tid to worker (thread message), then in worker:
        var cli = NetAdopt(tid)               !! worker local handle

    NetTransfer(handle) -> transfer id, or -1 on bad handle.
    NetAdopt(tid) -> local handle, or -1 unknown/already claimed.
    Needs a wld build whose net ext has wld_net_transfer/adopt;
    on older builds calling these is a missing-function error.

</details>

### NetAdopt

`函数` · net_lib.wi:842

```weld
func NetAdopt(nl_tid)
```

（本声明前无文档注释）

## os.wi

os.wi：平台 / 引用 / 运行并捕获

<details><summary>日本語</summary>

os.wi：プラットフォーム / クォート / 実行して取得

</details>

### IsWindows

`函数` · os.wi:2

```weld
func IsWindows()
```

（本声明前无文档注释）

### WinPath

`函数` · os.wi:7

```weld
func WinPath(p)
```

（本声明前无文档注释）

### QuoteArg

`函数` · os.wi:22

```weld
func QuoteArg(s)
```

（本声明前无文档注释）

### RunCapture

`函数` · os.wi:38

```weld
func RunCapture(cmd, timeout_sec)
```

（本声明前无文档注释）

### SpawnInternalCommand

`函数` · os.wi:89

```weld
func SpawnInternalCommand(command)
```

SpawnInternalCommand(command): run a shell-internal
    command and wait for it to finish. On Windows the
    command is wrapped in cmd.exe /d /s /c, so cmd
    builtins (move/copy/del/ren/dir) work; wld_os_spawn
    alone is CreateProcess with no shell and cannot run
    them. On POSIX wld_os_spawn already goes through
    sh -c, so the command is passed as-is.
    Param: command - full command line; caller supplies
    quoting (CHQuote) and flags such as move /Y.
    Return: 1 on completion, 0 on spawn failure or
    30s timeout (process is killed).

## stdlib.wi

WeLD import 库
    一些数学运算库
    by DarkSpy 2008.11.19

<details><summary>日本語</summary>

WeLD import ライブラリ
    数学演算ライブラリ
    by DarkSpy 2008.11.19

</details>

### KEY

`变量` · stdlib.wi:5

```weld
var KEY, VAL
```

（本声明前无文档注释）

### GetType

`函数` · stdlib.wi:7

```weld
func GetType(param)
```

（本声明前无文档注释）

### PairLength

`函数` · stdlib.wi:12

```weld
func PairLength(ptbl)
```

（本声明前无文档注释）

### PairKey

`函数` · stdlib.wi:24

```weld
func PairKey(ptbl, ppos)
```

（本声明前无文档注释）

### PairValue

`函数` · stdlib.wi:36

```weld
func PairValue(ptbl, ppos)
```

（本声明前无文档注释）

### Pair

`函数` · stdlib.wi:73

```weld
func Pair(ptable, position)
```

Pair(ptable, position) -- by darkspy.
    Packs one table entry into a small table and returns it:
        var get = Pair(x, i)
        print(get[KEY] + "," + get[VAL])
    This is how a function hands back two things in WeLD: no
    multi-value return and no closure needed, the state travels
    inside the returned tbl.

    KEY and VAL (declared at the top of this file) are not the
    strings "KEY"/"VAL" and not values: the variable entities
    themselves are the keys. {KEY=0, VAL=0} creates two slots
    keyed by those global entities, and the caller reads them
    back with get[KEY] / get[VAL]. Do not replace them with
    string keys or RealValue(KEY) -- that is a different table.

    The "return tbl _={}" in the else branch is deliberate, not
    a typo. Literally it returns an empty table, but because
    return passes the entity connection (and KEY/VAL are global
    entities already bound into ret_tbl above), the caller still
    receives a table of length 2 whose get[KEY] and get[VAL]
    read 0. So a wrong argument prints "not a table" yet the
    caller's get[KEY]/get[VAL] stay readable and the program
    does not silently terminate. Do not "simplify" that line
    (to a bare return, nil, or an explicit empty table) without
    re-testing the wrong-argument path first.

### TableMerge

`函数` · stdlib.wi:96

```weld
func TableMerge(ktable, vtable)
```

TableMerge(ktable, vtable) -- by darkspy。
把两个表合并成一键一值：ktable 的值成为键，vtable 同位置的值成为值。
    tbl t1 = { 1, 2, 3 }
    tbl t2 = { "xy", "s", 6 }
    var m = TableMerge(t1, t2)   !! m[1]="xy" m[2]="s" m[3]=6
两个表必须有相同的 PairLength，否则返回错误字符串（下标访问前先检查类型）。函数值在合并后仍存活：存在 vtable 中的 func 可以取出并调用（引擎修复 2026-12-16）。

<details><summary>日本語</summary>

TableMerge(ktable, vtable) -- by darkspy。
2 つのテーブルを 1 キー 1 値に統合する：ktable の値がキーになり、vtable の同位置の値が値になる。
    tbl t1 = { 1, 2, 3 }
    tbl t2 = { "xy", "s", 6 }
    var m = TableMerge(t1, t2)   !! m[1]="xy" m[2]="s" m[3]=6
両テーブルは同じ PairLength でなければならない。そうでなければエラー文字列が返る（添字アクセス前に型を確認すること）。関数値は統合後も生き残る：vtable に入れた func は取り出して呼べる（エンジン修正 2026-12-16）。

</details>

<details><summary>English / 原文</summary>

TableMerge(ktable, vtable) -- by darkspy.
    Merge two tables value as a one key one value: the values
    of ktable become the keys, the values of vtable (same
    position) become the values.
        tbl t1 = { 1, 2, 3 }
        tbl t2 = { "xy", "s", 6 }
        var m = TableMerge(t1, t2)   !! m[1]="xy" m[2]="s" m[3]=6
    Both tables must have the same PairLength, otherwise an
    error string is returned (check the type before indexing).
    Function values survive the merge: a func stored in vtable
    can be taken out and called (engine fix 2026-12-16).

</details>

### HasKey

`函数` · stdlib.wi:127

```weld
func HasKey(tbl_name, key)
```

HasKey(tbl_name, key) -- by darkspy。
在 tbl_name 的键中查找 key。找到返回位置（0 起的 Pair 下标），找不到返回 -1：-1 是“没有这个键”的答案，用 < 0 判断。只有数字/字符串键用 == 比较；函数（以及表/nil）键被跳过，所以查找函数也回答 -1。
    var t = TableMerge({1,3,5}, {"x",10,"xx"})
    HasKey(t, 5)     !! 2
    HasKey(t, "yy")  !! -1 (not a key)

<details><summary>日本語</summary>

HasKey(tbl_name, key) -- by darkspy。
tbl_name のキーの中から key を探す。見つかれば位置（0 始まりの Pair 添字）、なければ -1 を返す：-1 が「そのキーはない」の答えで、< 0 で判定する。== で比較されるのは数値/文字列キーだけ；関数（およびテーブル/nil）キーは飛ばされるため、関数を探しても -1 が返る。
    var t = TableMerge({1,3,5}, {"x",10,"xx"})
    HasKey(t, 5)     !! 2
    HasKey(t, "yy")  !! -1 (not a key)

</details>

<details><summary>English / 原文</summary>

HasKey(tbl_name, key) -- by darkspy.
    Look up key among the keys of tbl_name. Returns the
    position (0-based Pair index) when found, -1 when not
    found: -1 is the "no such key" answer, test with < 0.
    Only number/string keys are compared with ==; function
    (and table/nil) keys are skipped, and searching for a
    function therefore also answers -1.
        var t = TableMerge({1,3,5}, {"x",10,"xx"})
        HasKey(t, 5)     !! 2
        HasKey(t, "yy")  !! -1 (not a key)

</details>

### FindValue

`函数` · stdlib.wi:159

```weld
func FindValue(tbl_name, value)
```

FindValue(tbl_name, value) -- by darkspy。
反向查找：在 tbl_name 的值中找 value 并返回它的键。找不到返回 -1（注意：若 -1 本身是表中的键，两种情况看起来一样）。只有数字/字符串值被比较；函数（以及表/nil）值被跳过，与 HasKey 相同。
    var t = TableMerge({1,3,5}, {"x",10,"xx"})
    FindValue(t, 10)   !! 3
    FindValue(t, 99)   !! -1 (not a value)

<details><summary>日本語</summary>

FindValue(tbl_name, value) -- by darkspy。
逆引き：tbl_name の値の中から value を探し、そのキーを返す。なければ -1（注意：-1 自体がテーブルのキーだと、2 つの場合が見分けられない）。比較されるのは数値/文字列の値だけ；関数（およびテーブル/nil）の値は HasKey と同様に飛ばされる。
    var t = TableMerge({1,3,5}, {"x",10,"xx"})
    FindValue(t, 10)   !! 3
    FindValue(t, 99)   !! -1 (not a value)

</details>

<details><summary>English / 原文</summary>

FindValue(tbl_name, value) -- by darkspy.
    Reverse lookup: find value among the values of tbl_name
    and return its key. Returns -1 when not found (note: if
    -1 is itself a key in the table, the two cases look the
    same). Only number/string values are compared; function
    (and table/nil) values are skipped, as in HasKey.
        var t = TableMerge({1,3,5}, {"x",10,"xx"})
        FindValue(t, 10)   !! 3
        FindValue(t, 99)   !! -1 (not a value)

</details>

### TableCopyFallback

`函数` · stdlib.wi:190

```weld
func TableCopyFallback()
```

TableCopy 家族的回退，形状与下面的 StripFallback 相同：TableCopy/TableCopyAll/TableDeepCopy/TableDeepCopyAll 内部裸的 "return tbl _={}" 到达 var 调用方时是 NULL 而非表（2026-12-17 实测），所以回退走这个辅助函数，它的 ret_tbl 行恢复 Pair 式回退：长度 2，KEY/VAL 读出 0。

<details><summary>日本語</summary>

TableCopy 系のフォールバック。下の StripFallback と同じ形：TableCopy/TableCopyAll/TableDeepCopy/TableDeepCopyAll 内の素の "return tbl _={}" は var の呼び出し側へテーブルではなく NULL として届く（2026-12-17 実測）ため、フォールバックはこの補助関数を通り、その ret_tbl 行が Pair 式フォールバック（長さ 2、KEY/VAL は 0）を回復する。

</details>

<details><summary>English / 原文</summary>

Fallback for the TableCopy family, same shape as
    StripFallback below: a bare "return tbl _={}" inside
    TableCopy/TableCopyAll/TableDeepCopy/TableDeepCopyAll
    reaches a var caller as NULL, not a table (measured
    2026-12-17), so the fallback goes through this helper,
    whose ret_tbl line restores the Pair-style fallback,
    length 2 with KEY/VAL reading 0.

</details>

### TableCopy

`函数` · stdlib.wi:211

```weld
func TableCopy(s_table, from, to)
```

TableCopy(s_table, from, to) -- by darkspy。
把 s_table 中 [from, to) 位置的对复制到新表（0 起的 Pair 位置，to 不包含，与 for 循环的范围形状相同）。越界端点被钳制：from < 0 按 0，to > 长度按长度，所以 TableCopy(t, 0, 9999) 复制到末尾。若钳制后范围为空（from >= to），打印消息并返回空表。
浅拷贝：数字/字符串值被复制，但表或函数值与原表共享——通过副本改子表也会改到 s_table 中的它。从副本取出的函数值可以调用，与 TableMerge 相同。
    tbl t = { "a", "b", "c", "d" }
    var c = TableCopy(t, 1, 3)   !! keys 1,2 -> "b","c"

<details><summary>日本語</summary>

TableCopy(s_table, from, to) -- by darkspy。
s_table の [from, to) 位置のペアを新しいテーブルへコピーする（0 始まりの Pair 位置、to は含まない。for ループと同じ範囲の形）。範囲外の端はクランプされる：from < 0 は 0、to > 長さは長さとして扱うため、TableCopy(t, 0, 9999) は末尾までコピーする。クランプ後の範囲が空（from >= to）ならメッセージを表示し空テーブルを返す。
浅いコピー：数値/文字列の値はコピーされるが、テーブルや関数の値は元と共有される——コピー経由でサブテーブルを変えると s_table 側も変わる。コピーから取り出した関数値は TableMerge と同様に呼べる。
    tbl t = { "a", "b", "c", "d" }
    var c = TableCopy(t, 1, 3)   !! keys 1,2 -> "b","c"

</details>

<details><summary>English / 原文</summary>

TableCopy(s_table, from, to) -- by darkspy.
    Copy the pairs at positions [from, to) of s_table into a
    new table (0-based Pair positions, to is excluded, same
    range shape as a for loop). Out-of-range ends are clamped:
    from < 0 counts as 0, to > length counts as length, so
    TableCopy(t, 0, 9999) copies to the end. If the clamped
    range is empty (from >= to) a message is printed and an
    empty table is returned.
    Shallow copy: number/string values are copied, but a
    table or function value is shared with the original --
    changing a sub-table through the copy changes it in
    s_table too. A function value taken out of the copy can
    be called, same as in TableMerge.
        tbl t = { "a", "b", "c", "d" }
        var c = TableCopy(t, 1, 3)   !! keys 1,2 -> "b","c"

</details>

### TableCopyAll

`函数` · stdlib.wi:238

```weld
func TableCopyAll(s_table)
```

TableCopyAll(s_table) -- by darkspy。
复制 s_table 的每一对到新表。浅拷贝，与 TableCopy 相同：子表和函数与原表共享，不复制。

<details><summary>日本語</summary>

TableCopyAll(s_table) -- by darkspy。
s_table の全ペアを新しいテーブルへコピーする。TableCopy と同じ浅いコピー：サブテーブルと関数は元と共有され、複製されない。

</details>

<details><summary>English / 原文</summary>

TableCopyAll(s_table) -- by darkspy.
    Copy every pair of s_table into a new table. Shallow
    copy, same as TableCopy: sub-tables and functions are
    shared with the original, not duplicated.

</details>

### TableDeepCopyWalk

`函数` · stdlib.wi:275

```weld
func TableDeepCopyWalk(s_table, from, to, depth)
```

TableDeepCopy(s_table, from, to) -- 深拷贝，TableCopy 的对应物。与 TableCopy 相同的 [from, to) 范围和钳制，但表值被递归复制而非共享，所以通过副本改子表（或子子表）不会改 s_table。键不深拷贝（表键会改变身份、再也查不到），函数值共享而非复制：从深拷贝取出的函数可以调用，与 TableCopy 相同。
每个值在 TABLE 测试前都用 @() 解包：Pair 的 VAL 可能以 T_ELEMENT 形式到达，直接测试会漏掉子表的递归。
深度上限 64：WeLD 表是值，所以普通赋值建不出真正的环（a["self"] = a 嵌入的是有限快照），但嵌套超过上限的表——比如反复自存——会在那里停止递归、打印警告，该分支以空表返回，而不是递归到栈爆。没人把配置嵌 64 层；上限是护栏，不是功能。被两处共享的子表（DAG）每处各复制一份。
    tbl t3 = {10, 20}
    tbl t2 = {}  t2["x"] = t3
    tbl t1 = {}  t1["y"] = t2
    var c = TableDeepCopyAll(t1) !! c.y.x is its own table

<details><summary>日本語</summary>

TableDeepCopy(s_table, from, to) -- 深いコピー。TableCopy の対。TableCopy と同じ [from, to) 範囲とクランプだが、テーブルの値は共有されず再帰的にコピーされるため、コピー経由でサブテーブル（やそのサブ）を変えても s_table は変わらない。キーは深くコピーしない（テーブルキーは同一性が変わり引けなくなる）。関数値は複製せず共有する：深いコピーから取り出した関数は TableCopy と同様に呼べる。
各値は TABLE テストの前に @() で展開する：Pair の VAL は T_ELEMENT 形式で届くことがあり、直接テストするとサブテーブルの再帰を取りこぼす。
深さ上限は 64：WeLD のテーブルは値なので、通常の代入では本当の循環は作れない（a["self"] = a は有限のスナップショットを埋め込む）が、上限より深く入れ子になったテーブル——繰り返しの自己格納など——はそこで再帰を止め、警告を表示し、その枝は空テーブルとして返る。スタックを吹き飛ばすまで再帰はしない。設定を 64 段も入れ子にする人はいない；上限はガードレールであって機能ではない。2 か所で共有されるサブテーブル（DAG）は場所ごとにコピーされる。
    tbl t3 = {10, 20}
    tbl t2 = {}  t2["x"] = t3
    tbl t1 = {}  t1["y"] = t2
    var c = TableDeepCopyAll(t1) !! c.y.x is its own table

</details>

<details><summary>English / 原文</summary>

TableDeepCopy(s_table, from, to) -- deep copy, the
    counterpart of TableCopy. Same [from, to) range and
    clamping as TableCopy, but a table value is copied
    recursively instead of shared, so changing a sub-table
    (or a sub-sub-table) through the copy does not change
    s_table. Keys are not deep copied (a table key would
    change identity and could no longer be looked up), and
    function values are shared, not duplicated: a function
    taken out of the deep copy can be called, same as in
    TableCopy.
    Each value is unwrapped with @() before the TABLE test:
    Pair's VAL can arrive in T_ELEMENT form, and testing it
    directly would miss the recursion for a sub-table.
    Depth is capped at 64: WeLD tables are values, so a
    true cycle cannot be built by plain assignment
    (a["self"] = a embeds a finite snapshot), but a table
    nested deeper than the cap -- by repeated self-store,
    say -- stops recursing there, prints a warning, and
    that branch comes back as an empty table instead of
    recursing until the stack blows. Nobody nests config
    64 deep; the cap is a guard rail, not a feature. A
    sub-table shared by two places (a DAG) is copied once
    per place.
        tbl t3 = {10, 20}
        tbl t2 = {}  t2["x"] = t3
        tbl t1 = {}  t1["y"] = t2
        var c = TableDeepCopyAll(t1) !! c.y.x is its own table

</details>

### TableDeepCopy

`函数` · stdlib.wi:302

```weld
func TableDeepCopy(s_table, from, to)
```

（本声明前无文档注释）

### TableDeepCopyAll

`函数` · stdlib.wi:320

```weld
func TableDeepCopyAll(s_table)
```

TableDeepCopyAll(s_table) -- deep copy of every pair,
    the counterpart of TableCopyAll. See TableDeepCopy for
    what is duplicated (sub-tables, recursively) and what
    is shared (keys, functions).

### StripFallback

`函数` · stdlib.wi:358

```weld
func StripFallback()
```

Strip(s_table, keys) -- by darkspy。
逐层剥开嵌套表：keys 是键的表，按顺序应用，是把 t[keys[0]][keys[1]]... 写成一次分步调用的表形式。每一层在 TABLE 测试前都用 @() 解包，所以以 T_ELEMENT 形式到达的层（比如外层表的 t[1]）与普通表一样剥。只有数字/字符串键被查找（HasKey 做搜索，键重复时先匹配者胜）；最后一层可以是任意值，所以单键 Strip 可以返回数字或字符串，不只是表。keys 必须是 tbl 变量：表字面量不能作参数传递。
若 keys 不是表、中间层不是表、或键找不到，打印消息并返回通常的 tbl _={} 回退，而不是崩溃。它走 StripFallback，因为 Strip 内部裸的 "return tbl _={}" 在循环调用过 Pair/HasKey 后，到达 var 调用方时是数字 0 而非表（2026-12-17 实测）；辅助函数的 ret_tbl 行恢复 Pair 式回退：长度 2，KEY/VAL 读出 0。空 keys 表什么都不剥，原样返回 s_table。
    tbl abc = { "v"=2, 3, "b"=28, 4 }
    tbl abc1 = { "Vv"=33, "xx"=@(abc), 0 }
    tbl def = { 3=20, 0=99, "x"=@(abc1), 56=78 }
    tbl abc2 = { @(abc), @(def) }
    tbl keys = { "x", "xx" }
    var get = Strip(abc2[1], keys)  !! get is abc

<details><summary>日本語</summary>

Strip(s_table, keys) -- by darkspy。
入れ子のテーブルを 1 段ずつ剥がす：keys はキーのテーブルで順に適用される。t[keys[0]][keys[1]]... を 1 回の段階的呼び出しで書くテーブル形式である。各段は TABLE テストの前に @() で展開されるため、T_ELEMENT 形式で届いた段（外側テーブルの t[1] など）も通常のテーブルと同じに剥がれる。引かれるのは数値/文字列キーだけ（探索は HasKey、キー重複時は最初の一致が勝つ）；最後の段は任意の値でよいため、キー 1 つの Strip はテーブルだけでなく数値や文字列も返せる。keys は tbl 変数でなければならない：テーブルリテラルは引数として渡せない。
keys がテーブルでない、中間の段がテーブルでない、キーが見つからない場合は、メッセージを表示して通常の tbl _={} フォールバックを返し、落ちない。StripFallback を通るのは、Strip 内の素の "return tbl _={}" が、ループが Pair/HasKey を呼んだ後では var の呼び出し側へテーブルではなく数値 0 として届くためである（2026-12-17 実測）；補助関数の ret_tbl 行が Pair 式フォールバック（長さ 2、KEY/VAL は 0）を回復する。空の keys テーブルは何も剥がさず s_table をそのまま返す。
    tbl abc = { "v"=2, 3, "b"=28, 4 }
    tbl abc1 = { "Vv"=33, "xx"=@(abc), 0 }
    tbl def = { 3=20, 0=99, "x"=@(abc1), 56=78 }
    tbl abc2 = { @(abc), @(def) }
    tbl keys = { "x", "xx" }
    var get = Strip(abc2[1], keys)  !! get is abc

</details>

<details><summary>English / 原文</summary>

Strip(s_table, keys) -- by darkspy.
    Peel nested tables layer by layer: keys is a table of
    keys, applied in order, the table form of writing
    t[keys[0]][keys[1]]... in one stepwise call. Each layer
    is unwrapped with @() before the TABLE test, so a layer
    arriving in T_ELEMENT form (t[1] of an outer table, say)
    peels the same as a plain table. Only number/string
    keys are looked up (HasKey does the searching, first
    match wins if a key repeats); the final layer may be
    any value, so a one-key Strip can return a number or
    string, not only a table. keys must be a tbl variable:
    a table literal cannot be passed as an argument.
    If keys is not a table, a middle layer is not a table,
    or a key is not found, a message is printed and the
    usual tbl _={} fallback is returned instead of
    crashing. It goes through StripFallback because a
    bare "return tbl _={}" inside Strip, after the loop
    has called Pair/HasKey, reaches a var caller as the
    number 0, not a table (measured 2026-12-17); the
    helper's ret_tbl line restores the Pair-style
    fallback, length 2 with KEY/VAL reading 0. An empty
    keys table peels nothing and returns s_table as-is.
        tbl abc = { "v"=2, 3, "b"=28, 4 }
        tbl abc1 = { "Vv"=33, "xx"=@(abc), 0 }
        tbl def = { 3=20, 0=99, "x"=@(abc1), 56=78 }
        tbl abc2 = { @(abc), @(def) }
        tbl keys = { "x", "xx" }
        var get = Strip(abc2[1], keys)  !! get is abc

</details>

### Strip

`函数` · stdlib.wi:364

```weld
func Strip(s_table, keys)
```

（本声明前无文档注释）

### DispatchFallback

`函数` · stdlib.wi:442

```weld
func DispatchFallback()
```

Dispatch / Dispatch0 / DispatchName / DispatchName0 --
    dynamic dispatch by name, the library form of darkspy's
    pattern
        tbl xx = {"20"=30, "B"=10, foo()=20, 2=foo}
        tbl enum = { "bird", "cat", "dog", "tiger" }
        var aa = xx[@(FindValue(enum, "dog"))]
        print(aa())
    FindValue reverse-looks-up "dog" in enum and answers its
    key (positional keys are 0-based, so "dog" answers 2), and
    that key picks the handler out of the map table. Name and
    implementation stay decoupled: a config file or command
    line carries only the name, the tables carry the code.
    That is command dispatch, a state machine step, or an
    event callback, in one call instead of an if/elseif chain.

        Dispatch(name, enum_tbl, map_tbl, arg)
            handler takes exactly one parameter, arg is passed
            to it (pass 0 when the handler ignores it, but it
            must still declare the parameter).
        Dispatch0(name, enum_tbl, map_tbl)
            handler takes no parameter, as foo() above.
        DispatchName(name, map_tbl, arg)
        DispatchName0(name, map_tbl)
            direct form, no enum table: map_tbl maps the name
            itself to the handler, {"start"=StartFn, ...}.

    WeLD checks parameter counts strictly, so the 0/1 split
    is not decoration: a 0-parameter handler called through
    Dispatch is a runtime "function params error", and a
    1-parameter handler called through Dispatch0 likewise.
    Pick the form that matches the handler.

    The handler's return value is the Dispatch return value,
    any type. enum_tbl and map_tbl must be tbl variables (a
    table literal cannot be passed as an argument), and name
    is looked up as a number/string only, as in FindValue.
    If name is not in enum_tbl, the key is not in map_tbl, or
    the value found is not a function (xx["20"] is 30, say),
    a message is printed and the usual fallback table is
    returned instead of crashing; it goes through
    DispatchFallback for the same reason as StripFallback.
    Lookup goes through HasKey+Pair, never map_tbl[@(key)]
    directly: a missing key read by direct indexing can
    arrive wearing FUNCTION type (measured 2026-12-17), so
    only the Pair walk tells "not there" from a handler.
        func OnStart(x) { return "started " + x }
        tbl cmds = {"start"=OnStart}
        DispatchName("start", cmds, "now")  !! "started now"

### DispatchLookup

`函数` · stdlib.wi:448

```weld
func DispatchLookup(map_tbl, key)
```

（本声明前无文档注释）

### DispatchKey

`函数` · stdlib.wi:474

```weld
func DispatchKey(name, enum_tbl)
```

（本声明前无文档注释）

### Dispatch

`函数` · stdlib.wi:489

```weld
func Dispatch(name, enum_tbl, map_tbl, arg)
```

（本声明前无文档注释）

### Dispatch0

`函数` · stdlib.wi:499

```weld
func Dispatch0(name, enum_tbl, map_tbl)
```

（本声明前无文档注释）

### DispatchName

`函数` · stdlib.wi:509

```weld
func DispatchName(name, map_tbl, arg)
```

（本声明前无文档注释）

### DispatchName0

`函数` · stdlib.wi:517

```weld
func DispatchName0(name, map_tbl)
```

（本声明前无文档注释）

### FOREACH_STOP

`变量` · stdlib.wi:583

```weld
var FOREACH_STOP, FOREACH_INDEX
```

foreach(x, in, tb) -- by darkspy.
    Callback traversal: x is the start Pair index, in is the
    callback, tb is the table. The call reads like the thing
    it does:
        func IN(k, v) { print("k and v :" + k + "," + v) }
        var c = 2              !! from index 2
        foreach(c, IN, xx)     !! c IN xx, like Python's in
    in/foreach are ordinary names in WeLD, not keywords.
    The callback is called as in(key, value) once per entry
    from x to the end; its return value is ignored here.
    Returns how many entries were visited, -1 on a bad
    argument (message printed, program continues).

    foreach_stop(x, in, tb, stop_value) is the sentinel
    form, the same idea as a C variadic list ending in a
    stop value: the callback returns a value each round,
    and when that value equals stop_value the walk stops
    at once, later entries are not visited. Returns the
    Pair index where it stopped, -1 when the whole table
    was walked (or on a bad argument, message printed).
    stop_value must be a number or a string, and only a
    callback return of the same type is ever compared, so
    returning a table/function is safe (never matches).
    The callback MUST return explicitly in this form:
    measured 2026-12-18, a callback that falls off its end
    returns its first argument (the key), so a key equal
    to stop_value would stop the walk by accident.

    foreach_ctx(x, in, tb, ctx) carries state, because
    WeLD has no closures and a table argument is a copy:
    changes a callback makes to ctx are NOT visible to the
    caller (measured), so the callback is called as
    in(key, value, ctx) and must RETURN ctx; the returned
    table is threaded into the next round, and the final
    ctx is the foreach_ctx return value:
        func Acc(k, v, ctx) { ctx["sum"] = ctx["sum"] + v return ctx }
        tbl ctx = {"sum"=0}
        ctx = foreach_ctx(0, Acc, xx, ctx)
    Returning a non-table keeps the previous ctx. To stop
    early from the ctx form the return channel is already
    carrying ctx, so set the entity flag instead:
    ctx[FOREACH_STOP] = 1 before returning ctx. Either
    way ctx[FOREACH_INDEX] ends as the last visited Pair
    index, -1 when nothing was visited. FOREACH_STOP is
    reset to 0 at entry. ctx must be a tbl variable.

    Common rules: x below 0 starts at 0; x at or past the
    end visits nothing (foreach returns 0, foreach_stop
    -1, foreach_ctx the ctx with FOREACH_INDEX -1); an
    empty table behaves the same. tb must be a tbl
    variable, in a 2-parameter function (3 for ctx);
    parameter counts are checked strictly. The walk runs
    over a snapshot: tb arrives by value and PairLength is
    read once at entry, so a callback changing the
    original table does not change what is visited
    (measured: a value overwritten mid-walk is still
    visited with its old value, entries added mid-walk
    are not visited).

### ForeachCheck

`函数` · stdlib.wi:585

```weld
func ForeachCheck(x, in, tb, who)
```

（本声明前无文档注释）

### foreach

`函数` · stdlib.wi:596

```weld
func foreach(x, in, tb)
```

（本声明前无文档注释）

### foreach_stop

`函数` · stdlib.wi:614

```weld
func foreach_stop(x, in, tb, stop_value)
```

（本声明前无文档注释）

### foreach_ctx

`函数` · stdlib.wi:639

```weld
func foreach_ctx(x, in, tb, ctx)
```

（本声明前无文档注释）

### Sleep

`函数` · stdlib.wi:667

```weld
func Sleep(number)
```

（本声明前无文档注释）

### Random

`函数` · stdlib.wi:675

```weld
func Random(from, to)
```

（本声明前无文档注释）

### RunProgram

`函数` · stdlib.wi:681

```weld
func RunProgram(param)
```

（本声明前无文档注释）

### RealValue

`函数` · stdlib.wi:689

```weld
func RealValue(param)
```

（本声明前无文档注释）

### RV

`函数` · stdlib.wi:695

```weld
func RV(param)
```

short aliases of RealValue: RV(x) and @(x)

### 

`函数` · stdlib.wi:700

```weld
func @(param)
```

（本声明前无文档注释）

### CH_LF

`变量` · stdlib.wi:711

```weld
var CH_LF = "
```

control characters. WeLD string literals have NO escape
    sequences (a backslash is just a backslash), so the control
    characters are written literally below, and the quote and
    backslash characters are extracted from two-character strings
    (a lone one cannot be written as a literal).

### CH_CR

`变量` · stdlib.wi:713

```weld
var CH_CR = wld_str_chr(13)
```

原是字面 CR 字节，被编辑器规范化成 LF；chr(13) 免疫

<details><summary>日本語</summary>

もとは文字通りの CR バイトで、エディタに LF へ正規化された；chr(13) は影響を受けない

</details>

<details><summary>English / 原文</summary>

was literal CR byte, editor-normalized to LF; chr(13) immune

</details>

### CH_TAB

`变量` · stdlib.wi:714

```weld
var CH_TAB = "	"
```

（本声明前无文档注释）

### CHQuote

`函数` · stdlib.wi:715

```weld
func CHQuote() { return wld_str_char("a\"b", 2) }
```

（本声明前无文档注释）

### CHBackslash

`函数` · stdlib.wi:716

```weld
func CHBackslash() { return wld_str_char("\\", 0) }
```

（本声明前无文档注释）

### NumStr

`函数` · stdlib.wi:722

```weld
func NumStr(pnum)
```

phase 8 additions: number / date formatting and self location.
    The date functions format the wld_date_time() field table; an
    ISO 8601 string is just the fields concatenated (ISODate).

### Pad2

`函数` · stdlib.wi:741

```weld
func Pad2(pnum)
```

（本声明前无文档注释）

### Pad3

`函数` · stdlib.wi:748

```weld
func Pad3(pnum)
```

（本声明前无文档注释）

### Date

`函数` · stdlib.wi:756

```weld
func Date()
```

（本声明前无文档注释）

### Time

`函数` · stdlib.wi:762

```weld
func Time()
```

（本声明前无文档注释）

### DateTime

`函数` · stdlib.wi:768

```weld
func DateTime()
```

（本声明前无文档注释）

### ISODate

`函数` · stdlib.wi:774

```weld
func ISODate()
```

（本声明前无文档注释）

### SelfPath

`函数` · stdlib.wi:785

```weld
func SelfPath()
```

SelfPath: this script's own absolute path, from wld_lang_arg
    (entry 1), resolved against the working directory when the
    launcher passed a relative path. ScriptDir is its directory.
    This is how mld finds its install tree (the __FILE__ role).

### ScriptDir

`函数` · stdlib.wi:804

```weld
func ScriptDir()
```

（本声明前无文档注释）

### PathJoin

`函数` · stdlib.wi:829

```weld
func PathJoin(pa, pb)
```

（本声明前无文档注释）

### SplitCh

`函数` · stdlib.wi:840

```weld
func SplitCh(stxt, sch)
```

SplitCh(text, ch): split a string on a one-character separator
    into a table of fields. Empty fields are skipped.

## string.wi

string 库
  DarkSpy. 08.12.12 创建

  2026-12-21：快速路径包装 2026-12-21 新增的 C 原语 ...

<details><summary>日本語</summary>

string ライブラリ
  DarkSpy. 08.12.12 作成

  2026-12-21：高速経路は 2026-12-21 追加の C 原語を包む ...

</details>

### STR_FAST

`变量` · string.wi:18

```weld
var STR_FAST = -1
```

（本声明前无文档注释）

### StrSetFast

`函数` · string.wi:20

```weld
func StrSetFast(v)
```

（本声明前无文档注释）

### StrProbeFast

`函数` · string.wi:26

```weld
func StrProbeFast()
```

（本声明前无文档注释）

### StrFindSlow

`函数` · string.wi:66

```weld
func StrFindSlow(str, to_find)
```

（本声明前无文档注释）

### SubStrSlow

`函数` · string.wi:102

```weld
func SubStrSlow(str, location, len)
```

string, number, number

<details><summary>源码</summary>

```weld
func SubStrSlow(str, location, len) !! string, number, number
```

</details>

### StrIsSpace

`函数` · string.wi:122

```weld
func StrIsSpace(c)
```

2026 年新增：Trim/Lower/Upper/StartsWith/EndsWith/Contains/Split/Replace

<details><summary>日本語</summary>

2026 年追加：Trim/Lower/Upper/StartsWith/EndsWith/Contains/Split/Replace

</details>

<details><summary>English / 原文</summary>

2026 additions: Trim/Lower/Upper/StartsWith/EndsWith/Contains/Split/Replace

</details>

### TrimSlow

`函数` · string.wi:128

```weld
func TrimSlow(str)
```

（本声明前无文档注释）

### LowerSlow

`函数` · string.wi:162

```weld
func LowerSlow(str)
```

（本声明前无文档注释）

### UpperSlow

`函数` · string.wi:186

```weld
func UpperSlow(str)
```

（本声明前无文档注释）

### StartsWithSlow

`函数` · string.wi:210

```weld
func StartsWithSlow(str, pre)
```

（本声明前无文档注释）

### EndsWithSlow

`函数` · string.wi:222

```weld
func EndsWithSlow(str, suf)
```

（本声明前无文档注释）

### ContainsSlow

`函数` · string.wi:235

```weld
func ContainsSlow(str, sub)
```

（本声明前无文档注释）

### SplitSlow

`函数` · string.wi:240

```weld
func SplitSlow(str, sep)
```

（本声明前无文档注释）

### ReplaceSlow

`函数` · string.wi:299

```weld
func ReplaceSlow(str, from, to)
```

（本声明前无文档注释）

### StrFind

`函数` · string.wi:354

```weld
func StrFind(str, to_find)
```

---- 2026-12-21 public wrappers: C fast path, *Slow fallback ----

### StrFindFrom

`函数` · string.wi:364

```weld
func StrFindFrom(str, to_find, from)
```

（本声明前无文档注释）

### StrFindAny

`函数` · string.wi:375

```weld
func StrFindAny(str, set, from)
```

（本声明前无文档注释）

### StrByte

`函数` · string.wi:387

```weld
func StrByte(str, i)
```

（本声明前无文档注释）

### SubStr

`函数` · string.wi:393

```weld
func SubStr(str, location, len)
```

（本声明前无文档注释）

### Trim

`函数` · string.wi:404

```weld
func Trim(str)
```

（本声明前无文档注释）

### Lower

`函数` · string.wi:437

```weld
func Lower(str)
```

（本声明前无文档注释）

### Upper

`函数` · string.wi:442

```weld
func Upper(str)
```

（本声明前无文档注释）

### StartsWith

`函数` · string.wi:467

```weld
func StartsWith(str, pre)
```

（本声明前无文档注释）

### EndsWith

`函数` · string.wi:478

```weld
func EndsWith(str, suf)
```

（本声明前无文档注释）

### Contains

`函数` · string.wi:490

```weld
func Contains(str, sub)
```

（本声明前无文档注释）

### Split

`函数` · string.wi:495

```weld
func Split(str, sep)
```

（本声明前无文档注释）

### Replace

`函数` · string.wi:525

```weld
func Replace(str, from, to)
```

（本声明前无文档注释）

## url.wi

url.wi：UrlParse（表：scheme/host/port/path）、UrlDecode、UrlEncode。百分号编码以 ASCII 为主。

<details><summary>日本語</summary>

url.wi：UrlParse（テーブル：scheme/host/port/path）、UrlDecode、UrlEncode。パーセント符号化は ASCII 中心。

</details>

### UrlSub

`函数` · url.wi:3

```weld
func UrlSub(s, a, b)
```

（本声明前无文档注释）

### UrlFind

`函数` · url.wi:10

```weld
func UrlFind(s, sub, from)
```

（本声明前无文档注释）

### UrlParse

`函数` · url.wi:35

```weld
func UrlParse(url)
```

（本声明前无文档注释）

### UrlHexVal

`函数` · url.wi:72

```weld
func UrlHexVal(c)
```

（本声明前无文档注释）

### UrlChr

`函数` · url.wi:86

```weld
func UrlChr(n)
```

（本声明前无文档注释）

### UrlDecode

`函数` · url.wi:110

```weld
func UrlDecode(s)
```

（本声明前无文档注释）

### UrlEncode

`函数` · url.wi:138

```weld
func UrlEncode(s)
```

（本声明前无文档注释）

### UrlByteOf

`函数` · url.wi:164

```weld
func UrlByteOf(c)
```

（本声明前无文档注释）

## wstring.wi

============================================================
  wstring.wi - WString 分块字符串(数据槽  ...

<details><summary>日本語</summary>

============================================================
  wstring.wi - WString 分割文字列（データスロット ...

</details>

### WS_MAX_OPS

`变量` · wstring.wi:15

```weld
var WS_MAX_OPS = 32
```

（本声明前无文档注释）

### WSGet

`函数` · wstring.wi:17

```weld
func WSGet(ws, key)
```

（本声明前无文档注释）

### WSNew

`函数` · wstring.wi:29

```weld
func WSNew(size)
```

（本声明前无文档注释）

### WSList

`函数` · wstring.wi:41

```weld
func WSList(ws)
```

内部: 取 operate_list

### WSAddOp

`函数` · wstring.wi:47

```weld
func WSAddOp(ws, op)
```

内部: 追加操作, 超上限折叠最旧一半进基槽

<details><summary>日本語</summary>

内部：操作を追加。上限超過時は最古の半分を基底スロットへ折り畳む

</details>

### WSCat

`函数` · wstring.wi:61

```weld
func WSCat(ws, text)
```

拼接: 只记操作, 数据进新槽

<details><summary>日本語</summary>

連結：操作だけを記録し、データは新しいスロットへ

</details>

### WSDel

`函数` · wstring.wi:71

```weld
func WSDel(ws, text)
```

删除子串: 记减法操作

<details><summary>日本語</summary>

部分文字列の削除：減算操作を記録

</details>

### WSToString

`函数` · wstring.wi:81

```weld
func WSToString(ws)
```

输出: 基槽 + 按 operate_list 顺序拼/删

<details><summary>日本語</summary>

出力：基底スロット + operate_list の順に連結/削除

</details>

### WSCompact

`函数` · wstring.wi:103

```weld
func WSCompact(ws)
```

折叠: 当前结果进基槽, 清空 operate_list

<details><summary>日本語</summary>

折り畳み：現在の結果を基底スロットへ入れ、operate_list を空にする

</details>

### WSUndo

`函数` · wstring.wi:114

```weld
func WSUndo(ws)
```

回退最后一条操作

<details><summary>日本語</summary>

最後の操作を取り消す

</details>

### WSLength

`函数` · wstring.wi:133

```weld
func WSLength(ws)
```

（本声明前无文档注释）

### WSFind

`函数` · wstring.wi:138

```weld
func WSFind(ws, text)
```

（本声明前无文档注释）

### WSMatch

`函数` · wstring.wi:143

```weld
func WSMatch(ws, text)
```

（本声明前无文档注释）

### WSReplace

`函数` · wstring.wi:149

```weld
func WSReplace(ws, old_text, new_text)
```

（本声明前无文档注释）

### WSSub

`函数` · wstring.wi:159

```weld
func WSSub(ws, start, length)
```

（本声明前无文档注释）

### WSInsert

`函数` · wstring.wi:164

```weld
func WSInsert(ws, pos, text)
```

（本声明前无文档注释）

### WSClear

`函数` · wstring.wi:175

```weld
func WSClear(ws)
```

（本声明前无文档注释）

### WSPrint

`函数` · wstring.wi:180

```weld
func WSPrint(ws)
```

（本声明前无文档注释）

### WSBatch

`函数` · wstring.wi:186

```weld
func WSBatch(ws)
```

应用 ws 自己的 ws_oplist, applied 令牌防重复

### WSUpper

`函数` · wstring.wi:195

```weld
func WSUpper(ws)
```

===== 补齐常用操作 =====

<details><summary>日本語</summary>

===== よく使う操作を補完 =====

</details>

### WSLower

`函数` · wstring.wi:202

```weld
func WSLower(ws)
```

（本声明前无文档注释）

### WSTrim

`函数` · wstring.wi:209

```weld
func WSTrim(ws)
```

（本声明前无文档注释）

### WSStartsWith

`函数` · wstring.wi:216

```weld
func WSStartsWith(ws, pre)
```

（本声明前无文档注释）

### WSEndsWith

`函数` · wstring.wi:220

```weld
func WSEndsWith(ws, suf)
```

（本声明前无文档注释）

### WSSplit

`函数` · wstring.wi:224

```weld
func WSSplit(ws, sep)
```

（本声明前无文档注释）

### WSRepeat

`函数` · wstring.wi:228

```weld
func WSRepeat(ws, n)
```

（本声明前无文档注释）

### WSReverse

`函数` · wstring.wi:246

```weld
func WSReverse(ws)
```

（本声明前无文档注释）

### WSCount

`函数` · wstring.wi:264

```weld
func WSCount(ws, text)
```

（本声明前无文档注释）

## packages/index.wi

## packages/encoding/encoding.wi

encoding.wi -- 编码转换包（2026-12-25 更新）。

    两层：
    1. 原生 ext（ext/encodi ...

<details><summary>日本語</summary>

encoding.wi -- 文字コード変換パッケージ（2026-12-25 更新）。

    2 層：
    1. ネイティブ ext（ext/encodi ...

</details>

### encoding_load_rc

`变量` · packages/encoding/encoding.wi:18

```weld
var encoding_load_rc = wld_native_load("encoding")
```

encoding_load_rc -- 1 if native encoding ext loaded, else 0.
    Pure-Weld GBK fallback works either way.

### DOC_FAST

`变量` · packages/encoding/encoding.wi:19

```weld
var DOC_FAST = StrProbeFast()
```

（本声明前无文档注释）

### EncSlice

`函数` · packages/encoding/encoding.wi:23

```weld
func EncSlice(s, pos, len)
```

EncSlice(s, pos, len) -- substring s[pos, pos+len), fast path.
    Internal helper of encoding.wi.

### EncFindFrom

`函数` · packages/encoding/encoding.wi:33

```weld
func EncFindFrom(s, sub, pos)
```

EncFindFrom(s, sub, pos) -- pos 处或之后 sub 的下标，缺失为 -1。encoding.wi 的内部辅助。

<details><summary>日本語</summary>

EncFindFrom(s, sub, pos) -- pos 以降で sub の添字、なければ -1。encoding.wi の内部補助。

</details>

<details><summary>English / 原文</summary>

EncFindFrom(s, sub, pos) -- index of sub in s at/after pos, -1 if absent.
    Internal helper of encoding.wi.

</details>

### EncFindAny

`函数` · packages/encoding/encoding.wi:42

```weld
func EncFindAny(s, set, pos)
```

EncFindAny(s, set, pos) -- 第一个 >= pos 且其字节在 set 中的下标，无则 -1。encoding.wi 的内部辅助。

<details><summary>日本語</summary>

EncFindAny(s, set, pos) -- バイトが set に含まれる最初の >= pos の添字、なければ -1。encoding.wi の内部補助。

</details>

<details><summary>English / 原文</summary>

EncFindAny(s, set, pos) -- first index >= pos whose byte is in set, -1 if none.
    Internal helper of encoding.wi.

</details>

### ENC_GBK_TABLE

`变量` · packages/encoding/encoding.wi:49

```weld
var ENC_GBK_TABLE = ""
```

（本声明前无文档注释）

### EncGbkTable

`函数` · packages/encoding/encoding.wi:54

```weld
func EncGbkTable()
```

EncGbkTable() -- lazy-build the embedded GBK->UTF-8 table.
    23940 slots (lead 0x81-0xFE x 190 trails), 3 UTF-8 bytes each,
    verified against iconv CP936. Built only on first GBK use.

### EncByteAt

`函数` · packages/encoding/encoding.wi:184

```weld
func EncByteAt(s, i)
```

EncByteAt(s, i) -- 位置 i 处的字节值 0-255。

<details><summary>日本語</summary>

EncByteAt(s, i) -- 位置 i のバイト値 0-255。

</details>

<details><summary>English / 原文</summary>

EncByteAt(s, i) -- byte value 0-255 at position i.

</details>

### EncUtf8SeqLen

`函数` · packages/encoding/encoding.wi:195

```weld
func EncUtf8SeqLen(s, i, n)
```

EncUtf8SeqLen(s, i, n) -- i 处有效 UTF-8 序列的长度，无效为 0。严格：拒绝过长、代理、越界。

<details><summary>日本語</summary>

EncUtf8SeqLen(s, i, n) -- i における有効な UTF-8 列の長さ、無効なら 0。厳密：過長、サロゲート、範囲外を拒否。

</details>

<details><summary>English / 原文</summary>

EncUtf8SeqLen(s, i, n) -- length of valid UTF-8 sequence at i,
    0 if invalid. Strict: rejects overlong, surrogate, out of range.

</details>

### EncGbkPairUtf8

`函数` · packages/encoding/encoding.wi:250

```weld
func EncGbkPairUtf8(lead, trail)
```

EncGbkPairUtf8(lead, trail) -- 一个 GBK 对的 UTF-8 字符串，未分配/坏对为替换字符。

<details><summary>日本語</summary>

EncGbkPairUtf8(lead, trail) -- GBK 1 組の UTF-8 文字列。未割り当て/不正な組は置換文字。

</details>

<details><summary>English / 原文</summary>

EncGbkPairUtf8(lead, trail) -- UTF-8 string for one GBK pair,
    replacement char for unassigned/bad pairs.

</details>

### ENC_HISET

`变量` · packages/encoding/encoding.wi:261

```weld
var ENC_HISET = ""
```

（本声明前无文档注释）

### EncHiSet

`函数` · packages/encoding/encoding.wi:264

```weld
func EncHiSet()
```

EncHiSet() -- string of all high bytes 128-255, for fast scan.

### EncToUtf8

`函数` · packages/encoding/encoding.wi:284

```weld
func EncToUtf8(s)
```

EncToUtf8(s) -- 以 UTF-8 返回 s。纯 ASCII 和有效 UTF-8 原样通过；否则转换 GBK 对（混合 GBK/UTF-8 可处理，坏字节变 U+FFFD）。纯 Weld，无需原生 ext；需要快速字符串原语，旧 exe 原样返回 s。

<details><summary>日本語</summary>

EncToUtf8(s) -- s を UTF-8 で返す。純 ASCII と有効な UTF-8 はそのまま通る；そうでなければ GBK の組を変換する（GBK/UTF-8 混在も処理、悪いバイトは U+FFFD）。純 Weld でネイティブ ext 不要；高速文字列原語が必要で、古い exe は s をそのまま返す。

</details>

<details><summary>English / 原文</summary>

EncToUtf8(s) -- return s as UTF-8.
    Pure ASCII and valid UTF-8 pass through unchanged; otherwise
    GBK pairs are converted (mixed GBK/UTF-8 handled, bad bytes
    become U+FFFD). Pure Weld, no native ext needed; needs fast
    string primitives, old exe returns s unchanged.

</details>

### EncIsUtf8

`函数` · packages/encoding/encoding.wi:367

```weld
func EncIsUtf8(s)
```

EncIsUtf8(s) -- 若 s 是有效 UTF-8（ASCII 算）则 1，否则 0。

<details><summary>日本語</summary>

EncIsUtf8(s) -- s が有効な UTF-8（ASCII も含む）なら 1、そうでなければ 0。

</details>

<details><summary>English / 原文</summary>

EncIsUtf8(s) -- 1 if s is valid UTF-8 (ASCII counts), else 0.

</details>

### u8len

`函数` · packages/encoding/encoding.wi:390

```weld
func u8len(s)
```

u8len(s) -- UTF-8 字符串 s 的字符数（原生 ext）。

<details><summary>日本語</summary>

u8len(s) -- UTF-8 文字列 s の文字数（ネイティブ ext）。

</details>

<details><summary>English / 原文</summary>

u8len(s) -- character count of UTF-8 string s (native ext).

</details>

### u8sub

`函数` · packages/encoding/encoding.wi:396

```weld
func u8sub(s, from, count)
```

u8sub(s, from, count) -- 按字符的 UTF-8 子串（原生 ext）。

<details><summary>日本語</summary>

u8sub(s, from, count) -- 文字単位の UTF-8 部分文字列（ネイティブ ext）。

</details>

<details><summary>English / 原文</summary>

u8sub(s, from, count) -- UTF-8 substring by character (native ext).

</details>

### gbk2utf8

`函数` · packages/encoding/encoding.wi:404

```weld
func gbk2utf8(s)
```

gbk2utf8(s) -- GBK 字符串转 UTF-8。原生 ext 加载时用它；encoding.dll/libencoding.so 缺失时回退纯 Weld EncToUtf8。

<details><summary>日本語</summary>

gbk2utf8(s) -- GBK 文字列を UTF-8 へ。ネイティブ ext が読み込まれていればそれを使い、encoding.dll/libencoding.so がなければ純 Weld の EncToUtf8 へ戻る。

</details>

<details><summary>English / 原文</summary>

gbk2utf8(s) -- GBK string to UTF-8.
    Uses native ext when loaded; falls back to pure-Weld EncToUtf8
    when encoding.dll/libencoding.so is missing.

</details>

### utf82gbk

`函数` · packages/encoding/encoding.wi:411

```weld
func utf82gbk(s)
```

utf82gbk(s) -- UTF-8 字符串转 GBK（原生 ext）。

<details><summary>日本語</summary>

utf82gbk(s) -- UTF-8 文字列を GBK へ（ネイティブ ext）。

</details>

<details><summary>English / 原文</summary>

utf82gbk(s) -- UTF-8 string to GBK (native ext).

</details>

### sjis2utf8

`函数` · packages/encoding/encoding.wi:417

```weld
func sjis2utf8(s)
```

sjis2utf8(s) -- Shift_JIS 字符串转 UTF-8（原生 ext）。

<details><summary>日本語</summary>

sjis2utf8(s) -- Shift_JIS 文字列を UTF-8 へ（ネイティブ ext）。

</details>

<details><summary>English / 原文</summary>

sjis2utf8(s) -- Shift_JIS string to UTF-8 (native ext).

</details>

### utf82sjis

`函数` · packages/encoding/encoding.wi:423

```weld
func utf82sjis(s)
```

utf82sjis(s) -- UTF-8 字符串转 Shift_JIS（原生 ext）。

<details><summary>日本語</summary>

utf82sjis(s) -- UTF-8 文字列を Shift_JIS へ（ネイティブ ext）。

</details>

<details><summary>English / 原文</summary>

utf82sjis(s) -- UTF-8 string to Shift_JIS (native ext).

</details>

### euckr2utf8

`函数` · packages/encoding/encoding.wi:429

```weld
func euckr2utf8(s)
```

euckr2utf8(s) -- EUC-KR 字符串转 UTF-8（原生 ext）。

<details><summary>日本語</summary>

euckr2utf8(s) -- EUC-KR 文字列を UTF-8 へ（ネイティブ ext）。

</details>

<details><summary>English / 原文</summary>

euckr2utf8(s) -- EUC-KR string to UTF-8 (native ext).

</details>

### utf82euckr

`函数` · packages/encoding/encoding.wi:435

```weld
func utf82euckr(s)
```

utf82euckr(s) -- UTF-8 字符串转 EUC-KR（原生 ext）。

<details><summary>日本語</summary>

utf82euckr(s) -- UTF-8 文字列を EUC-KR へ（ネイティブ ext）。

</details>

<details><summary>English / 原文</summary>

utf82euckr(s) -- UTF-8 string to EUC-KR (native ext).

</details>

### to_full

`函数` · packages/encoding/encoding.wi:441

```weld
func to_full(s)
```

to_full(s) -- 半角转全角字符（原生 ext）。

<details><summary>日本語</summary>

to_full(s) -- 半角から全角文字へ（ネイティブ ext）。

</details>

<details><summary>English / 原文</summary>

to_full(s) -- half-width to full-width characters (native ext).

</details>

### to_half

`函数` · packages/encoding/encoding.wi:447

```weld
func to_half(s)
```

to_half(s) -- 全角转半角字符（原生 ext）。

<details><summary>日本語</summary>

to_half(s) -- 全角から半角文字へ（ネイティブ ext）。

</details>

<details><summary>English / 原文</summary>

to_half(s) -- full-width to half-width characters (native ext).

</details>

## packages/html/html.wi

html.wi -- HTML / 文档辅助包（2026-12-25）。从 welddoc.wld 提取：HTML 转义（G ...

<details><summary>日本語</summary>

html.wi -- HTML / ドキュメント補助パッケージ（2026-12-25）。welddoc.wld から抽出：HTML エスケープ（G ...

</details>

### DOC_QUOTE

`变量` · packages/html/html.wi:8

```weld
var DOC_QUOTE = CHQuote()
```

（本声明前无文档注释）

### DocSlice

`函数` · packages/html/html.wi:11

```weld
func DocSlice(s, pos, len)
```

DocSlice(s, pos, len) -- substring s[pos, pos+len).

### DocStartsWith

`函数` · packages/html/html.wi:20

```weld
func DocStartsWith(s, pre)
```

DocStartsWith(s, pre) -- 若 s 以 pre 开头则 1，否则 0。

<details><summary>日本語</summary>

DocStartsWith(s, pre) -- s が pre で始まれば 1、そうでなければ 0。

</details>

<details><summary>English / 原文</summary>

DocStartsWith(s, pre) -- 1 if s starts with pre, else 0.

</details>

### DocIsSpace

`函数` · packages/html/html.wi:30

```weld
func DocIsSpace(c)
```

DocIsSpace(c) -- 若 c 是空格/tab/CR/LF 则 1，否则 0。

<details><summary>日本語</summary>

DocIsSpace(c) -- c が空白/tab/CR/LF なら 1、そうでなければ 0。

</details>

<details><summary>English / 原文</summary>

DocIsSpace(c) -- 1 if c is space/tab/CR/LF, else 0.

</details>

### DocTrim

`函数` · packages/html/html.wi:41

```weld
func DocTrim(s)
```

DocTrim(s) -- 去掉首尾空白的 s。

<details><summary>日本語</summary>

DocTrim(s) -- 前後の空白を取り除いた s。

</details>

<details><summary>English / 原文</summary>

DocTrim(s) -- s with leading/trailing whitespace removed.

</details>

### DocTail

`函数` · packages/html/html.wi:72

```weld
func DocTail(s, pos)
```

DocTail(s, pos) -- 从 pos 到末尾的子串。

<details><summary>日本語</summary>

DocTail(s, pos) -- pos から末尾までの部分文字列。

</details>

<details><summary>English / 原文</summary>

DocTail(s, pos) -- substring from pos to end.

</details>

### DocLastIndexOf

`函数` · packages/html/html.wi:80

```weld
func DocLastIndexOf(s, sub)
```

DocLastIndexOf(s, sub) -- sub 在 s 中的最后下标，缺失为 -1。

<details><summary>日本語</summary>

DocLastIndexOf(s, sub) -- s 内で sub の最後の添字、なければ -1。

</details>

<details><summary>English / 原文</summary>

DocLastIndexOf(s, sub) -- last index of sub in s, -1 if absent.

</details>

### DocCharRank

`函数` · packages/html/html.wi:94

```weld
func DocCharRank(c)
```

DocCharRank(c) -- 单字符的排序秩（字节值）。

<details><summary>日本語</summary>

DocCharRank(c) -- 1 文字のソート順位（バイト値）。

</details>

<details><summary>English / 原文</summary>

DocCharRank(c) -- sort rank of one character (byte value).

</details>

### DocCompareStr

`函数` · packages/html/html.wi:107

```weld
func DocCompareStr(a, b)
```

DocCompareStr(a, b) -- -1/0/1 字符串比较，字节顺序。

<details><summary>日本語</summary>

DocCompareStr(a, b) -- -1/0/1 の文字列比較、バイト順。

</details>

<details><summary>English / 原文</summary>

DocCompareStr(a, b) -- -1/0/1 string compare, byte order.

</details>

### DocIsIdentChar

`函数` · packages/html/html.wi:132

```weld
func DocIsIdentChar(c)
```

DocIsIdentChar(c) -- 若 c 可出现在 Weld 标识符中（字母、数字、下划线、中文名的高字节）则 1。

<details><summary>日本語</summary>

DocIsIdentChar(c) -- c が Weld 識別子に入れる（英字、数字、アンダースコア、中国語名の高位バイト）なら 1。

</details>

<details><summary>English / 原文</summary>

DocIsIdentChar(c) -- 1 if c can be in a Weld identifier
    (letters, digits, underscore, high bytes for Chinese names).

</details>

### DocFirstIdent

`函数` · packages/html/html.wi:141

```weld
func DocFirstIdent(s)
```

DocFirstIdent(s) -- s 的首部标识符，无则空。

<details><summary>日本語</summary>

DocFirstIdent(s) -- s の先頭の識別子、なければ空。

</details>

<details><summary>English / 原文</summary>

DocFirstIdent(s) -- leading identifier of s, empty if none.

</details>

### DocFirstToken

`函数` · packages/html/html.wi:166

```weld
func DocFirstToken(s)
```

DocFirstToken(s) -- s 的首部 token；@ 之类符号名保留（在 (, =, 逗号, 花括号, 分号, 空格处停）。

<details><summary>日本語</summary>

DocFirstToken(s) -- s の先頭トークン；@ のような記号名は保持される（(, =, カンマ, 波括弧, セミコロン, 空白で止まる）。

</details>

<details><summary>English / 原文</summary>

DocFirstToken(s) -- leading token of s; symbol names like @
    are kept (stops at (, =, comma, brace, semicolon, space).

</details>

### DocStartsWord

`函数` · packages/html/html.wi:190

```weld
func DocStartsWord(s, word)
```

DocStartsWord(s, word) -- 若 s 以完整单词 word 开头则 1。

<details><summary>日本語</summary>

DocStartsWord(s, word) -- s が単語 word 全体で始まれば 1。

</details>

<details><summary>English / 原文</summary>

DocStartsWord(s, word) -- 1 if s starts with whole word.

</details>

### HtmlEscape

`函数` · packages/html/html.wi:225

```weld
func HtmlEscape(s)
```

HtmlEscape(s) -- 为 HTML 文本/属性用途转义 s。先把 GBK 转 UTF-8（EncToUtf8），再转义 & < > 引号和撇号。

<details><summary>日本語</summary>

HtmlEscape(s) -- HTML テキスト/属性用に s をエスケープする。まず GBK を UTF-8 へ変換し（EncToUtf8）、次に & < > 引用符とアポストロフィをエスケープする。

</details>

<details><summary>English / 原文</summary>

HtmlEscape(s) -- escape s for HTML text/attribute use.
    Converts GBK to UTF-8 first (EncToUtf8), then escapes
    & < > quote and apostrophe.

</details>

### DocIsWeldFile

`函数` · packages/html/html.wi:237

```weld
func DocIsWeldFile(name)
```

DocIsWeldFile(name) -- 若文件名以 .wld 或 .wi 结尾则 1。

<details><summary>日本語</summary>

DocIsWeldFile(name) -- ファイル名が .wld か .wi で終われば 1。

</details>

<details><summary>English / 原文</summary>

DocIsWeldFile(name) -- 1 if file name ends .wld or .wi.

</details>

### HtmlPageHead

`函数` · packages/html/html.wi:249

```weld
func HtmlPageHead(title)
```

HtmlPageHead(title) -- 左导航/右面板文档页（welddoc 布局）的独立 HTML 头 + CSS。调用方追加导航、主内容、HtmlPageTail()。

<details><summary>日本語</summary>

HtmlPageHead(title) -- 左ナビ/右ペインのドキュメントページ（welddoc レイアウト）用の単体 HTML ヘッド + CSS。呼び出し側がナビ、本文、HtmlPageTail() を追加する。

</details>

<details><summary>English / 原文</summary>

HtmlPageHead(title) -- standalone HTML head + CSS for a
    left-nav / right-pane document page (welddoc layout).
    Caller appends nav, main content, HtmlPageTail().

</details>

### HtmlPageTail

`函数` · packages/html/html.wi:263

```weld
func HtmlPageTail()
```

HtmlPageTail() -- HtmlPageHead 页面的闭合标签 + 搜索脚本。

<details><summary>日本語</summary>

HtmlPageTail() -- HtmlPageHead ページ用の閉じタグ + 検索スクリプト。

</details>

<details><summary>English / 原文</summary>

HtmlPageTail() -- closing tags + search script for HtmlPageHead pages.

</details>

## packages/native/native.wi

native.wi -- "native" 示例包的脚本侧。

    import 本文件会加载该包的共享 ...

<details><summary>日本語</summary>

native.wi -- "native" サンプルパッケージのスクリプト側。

    このファイルを import するとパッケージの共有 ... が読み込まれる

</details>

### native_load_rc

`变量` · packages/native/native.wi:14

```weld
var native_load_rc = wld_native_load("native")
```

（本声明前无文档注释）

### native_info

`函数` · packages/native/native.wi:17

```weld
func native_info()
```

（本声明前无文档注释）

## packages/random/random.wi

### random_load_rc

`变量` · packages/random/random.wi:2

```weld
var random_load_rc = wld_native_load("random")
```

（本声明前无文档注释）

### rand

`函数` · packages/random/random.wi:5

```weld
func rand(n)
```

（本声明前无文档注释）

### rand_range

`函数` · packages/random/random.wi:10

```weld
func rand_range(f,  t)
```

（本声明前无文档注释）

## packages/tunnel/tunnel.wi

tunnel.wi -- 隧道 / 反向代理辅助包（2026-12-25）。从 kitsutsuki.wld（啄木鸟 ...）提取

<details><summary>日本語</summary>

tunnel.wi -- トンネル / リバースプロキシ補助パッケージ（2026-12-25）。kitsutsuki.wld（啄木鳥 ...）から抽出

</details>

### KitNewTbl

`函数` · packages/tunnel/tunnel.wi:13

```weld
func KitNewTbl()
```

KitNewTbl() -- return a fresh empty table.

### KitSlice

`函数` · packages/tunnel/tunnel.wi:20

```weld
func KitSlice(ks_s, ks_pos, ks_len)
```

KitSlice(s, pos, len) -- 子串 s[pos, pos+len)，len<=0 时为空。

<details><summary>日本語</summary>

KitSlice(s, pos, len) -- 部分文字列 s[pos, pos+len)、len<=0 なら空。

</details>

<details><summary>English / 原文</summary>

KitSlice(s, pos, len) -- substring s[pos, pos+len), empty if len<=0.

</details>

### KitLog

`函数` · packages/tunnel/tunnel.wi:27

```weld
func KitLog(kl_msg)
```

KitLog(msg) -- 打印带时间戳的日志行，返回 1。

<details><summary>日本語</summary>

KitLog(msg) -- タイムスタンプ付きログ行を表示し、1 を返す。

</details>

<details><summary>English / 原文</summary>

KitLog(msg) -- print timestamped log line, return 1.

</details>

### KitNow

`函数` · packages/tunnel/tunnel.wi:35

```weld
func KitNow()
```

KitNow() -- 自午夜起的秒数，带毫秒小数。

<details><summary>日本語</summary>

KitNow() -- 真夜中からの秒数、ミリ秒の小数付き。

</details>

<details><summary>English / 原文</summary>

KitNow() -- seconds since midnight with msec fraction.

</details>

### KitGetStr

`函数` · packages/tunnel/tunnel.wi:49

```weld
func KitGetStr(kg_t, kg_key)
```

KitGetStr(t, key) -- 字符串值 t[key]，缺失/非字符串时为空。Pair 遍历：对实体键表安全，不插入 null。

<details><summary>日本語</summary>

KitGetStr(t, key) -- 文字列値 t[key]、欠落/文字列でなければ空。Pair 走査：実体キーのテーブルでも安全で、null を挿入しない。

</details>

<details><summary>English / 原文</summary>

KitGetStr(t, key) -- string value t[key], empty if absent/not string.
    Pair traversal: safe for entity-keyed tables, no null insertion.

</details>

### KitGetNum

`函数` · packages/tunnel/tunnel.wi:73

```weld
func KitGetNum(kn_t, kn_key, kn_def)
```

KitGetNum(t, key, def) -- 数字值 t[key] 或 def。数字字符串会被转换。

<details><summary>日本語</summary>

KitGetNum(t, key, def) -- 数値 t[key] または def。数値文字列は変換される。

</details>

<details><summary>English / 原文</summary>

KitGetNum(t, key, def) -- numeric value t[key] or def.
    Numeric strings are converted.

</details>

### KitSplitHostPort

`函数` · packages/tunnel/tunnel.wi:98

```weld
func KitSplitHostPort(kh_s, kh_is_host)
```

KitSplitHostPort(s, is_host) -- 拆 host:port；is_host=1 返回 host，0 返回 port 文本，输入坏时为空。

<details><summary>日本語</summary>

KitSplitHostPort(s, is_host) -- host:port を分割；is_host=1 は host、0 は port テキストを返し、不正な入力では空。

</details>

<details><summary>English / 原文</summary>

KitSplitHostPort(s, is_host) -- split host:port;
    is_host=1 returns host, 0 returns port text, empty on bad input.

</details>

### KitXorByte

`函数` · packages/tunnel/tunnel.wi:121

```weld
func KitXorByte(xb_a, xb_b)
```

KitXorByte(a, b) -- 两个字节 0-255 的按位异或。

<details><summary>日本語</summary>

KitXorByte(a, b) -- 2 バイト 0-255 のビット単位 XOR。

</details>

<details><summary>English / 原文</summary>

KitXorByte(a, b) -- bitwise XOR of two bytes 0-255.

</details>

### KitHex16

`函数` · packages/tunnel/tunnel.wi:142

```weld
func KitHex16(kx_v)
```

KitHex16(v) -- 16 位 v 的 4 位小写十六进制。

<details><summary>日本語</summary>

KitHex16(v) -- 16 ビット v の 4 桁小文字 16 進数。

</details>

<details><summary>English / 原文</summary>

KitHex16(v) -- 4-digit lowercase hex of 16-bit v.

</details>

### KitHashState

`函数` · packages/tunnel/tunnel.wi:159

```weld
func KitHashState(kh_msg, kh_hi, kh_lo)
```

KitHashState(msg, hi, lo) -- FNV-1a 风格哈希，16 位肢（float32 安全），返回 8 个十六进制数字。仅作密码门，不是强密码学；真正的保护用 TLS。

<details><summary>日本語</summary>

KitHashState(msg, hi, lo) -- FNV-1a 方式のハッシュ、16 ビット肢（float32 安全）、16 進 8 桁を返す。パスワードの門専用で強い暗号ではない；本当の保護には TLS を使うこと。

</details>

<details><summary>English / 原文</summary>

KitHashState(msg, hi, lo) -- FNV-1a style hash, 16-bit limbs
    (float32 safe), returns 8 hex digits. Password gate only,
    not strong cryptography; use TLS for real protection.

</details>

### KitHashHex

`函数` · packages/tunnel/tunnel.wi:196

```weld
func KitHashHex(khh_msg)
```

KitHashHex(msg) -- 默认种子的 KitHashState。

<details><summary>日本語</summary>

KitHashHex(msg) -- 既定シードの KitHashState。

</details>

<details><summary>English / 原文</summary>

KitHashHex(msg) -- KitHashState with default seed.

</details>

### KitField

`函数` · packages/tunnel/tunnel.wi:203

```weld
func KitField(kf_line, kf_idx)
```

KitField(line, idx) -- 第 idx 个空格分隔字段，缺失时为空。

<details><summary>日本語</summary>

KitField(line, idx) -- 空白区切りの idx 番目のフィールド、なければ空。

</details>

<details><summary>English / 原文</summary>

KitField(line, idx) -- idx-th space-separated field, empty if absent.

</details>

### KIT_CFG_TEXT

`变量` · packages/tunnel/tunnel.wi:213

```weld
var KIT_CFG_TEXT = ""
```

（本声明前无文档注释）

### KIT_CFG_POS

`变量` · packages/tunnel/tunnel.wi:214

```weld
var KIT_CFG_POS = 0
```

（本声明前无文档注释）

### KIT_CFG_LEN

`变量` · packages/tunnel/tunnel.wi:215

```weld
var KIT_CFG_LEN = 0
```

（本声明前无文档注释）

### KIT_CFG_ERR

`变量` · packages/tunnel/tunnel.wi:216

```weld
var KIT_CFG_ERR = ""
```

（本声明前无文档注释）

### KitCfgPeek

`函数` · packages/tunnel/tunnel.wi:217

```weld
func KitCfgPeek()
```

（本声明前无文档注释）

### KitCfgPeek2

`函数` · packages/tunnel/tunnel.wi:222

```weld
func KitCfgPeek2()
```

（本声明前无文档注释）

### KitCfgSkip

`函数` · packages/tunnel/tunnel.wi:227

```weld
func KitCfgSkip()
```

（本声明前无文档注释）

### KitCfgIsIdent

`函数` · packages/tunnel/tunnel.wi:274

```weld
func KitCfgIsIdent(pi_c)
```

（本声明前无文档注释）

### KitCfgIdent

`函数` · packages/tunnel/tunnel.wi:283

```weld
func KitCfgIdent()
```

（本声明前无文档注释）

### KitCfgString

`函数` · packages/tunnel/tunnel.wi:295

```weld
func KitCfgString()
```

（本声明前无文档注释）

### KitCfgNumber

`函数` · packages/tunnel/tunnel.wi:315

```weld
func KitCfgNumber()
```

（本声明前无文档注释）

### KitCfgValue

`函数` · packages/tunnel/tunnel.wi:328

```weld
func KitCfgValue()
```

（本声明前无文档注释）

### KitCfgTable

`函数` · packages/tunnel/tunnel.wi:364

```weld
func KitCfgTable()
```

（本声明前无文档注释）

### KitElapsed

`函数` · packages/tunnel/tunnel.wi:473

```weld
func KitElapsed(now, t0)
```

KitElapsed(now, t0) -- seconds from t0 to now, wraps at midnight.

### KitAuth

`函数` · packages/tunnel/tunnel.wi:485

```weld
func KitAuth(password, nonce, role, id)
```

KitAuth(password, nonce, role, id) -- 挑战应答十六进制。密码本身从不发送；nonce 阻止重放。弱密码 + 被捕获的应答可被离线暴力破解：用长随机密码和 TLS。

<details><summary>日本語</summary>

KitAuth(password, nonce, role, id) -- チャレンジ応答の 16 進数。パスワード自体は決して送られない；nonce がリプレイを防ぐ。弱いパスワード + 捕捉された応答はオフラインで総当たりできる：長くランダムなパスワードと TLS を使うこと。

</details>

<details><summary>English / 原文</summary>

KitAuth(password, nonce, role, id) -- challenge response hex.
    Password itself is never sent; nonce stops replay. Weak
    password + captured response can be brute-forced offline:
    use long random password and TLS.

</details>

### KitMakeNonce

`函数` · packages/tunnel/tunnel.wi:493

```weld
func KitMakeNonce(password, seed)
```

KitMakeNonce(password, seed) -- 由密码、时间和调用方种子生成的新 nonce 十六进制字符串。

<details><summary>日本語</summary>

KitMakeNonce(password, seed) -- パスワード、時刻、呼び出し側シードから作る新しい nonce の 16 進文字列。

</details>

<details><summary>English / 原文</summary>

KitMakeNonce(password, seed) -- fresh nonce hex string
    from password, time and caller seed.

</details>

### KitBackoffNext

`函数` · packages/tunnel/tunnel.wi:501

```weld
func KitBackoffNext(cur, cap)
```

KitBackoffNext(cur, cap) -- 下一次重连延迟：cur 的两倍，至少 2，至多 cap 秒。

<details><summary>日本語</summary>

KitBackoffNext(cur, cap) -- 次の再接続遅延：cur の 2 倍、最小 2、最大 cap 秒。

</details>

<details><summary>English / 原文</summary>

KitBackoffNext(cur, cap) -- next reconnect delay: double cur,
    at least 2, at most cap seconds.

</details>

### KitConfigLoad

`函数` · packages/tunnel/tunnel.wi:513

```weld
func KitConfigLoad(path)
```

KitConfigLoad(path) -- 加载 Weld 格式配置文件。文件内容：IDENT = value 赋值；value 是字符串、数字或表字面量；支持注释；任意后缀。返回 name->value 表，错误时 0（置 KIT_CFG_ERR）。

<details><summary>日本語</summary>

KitConfigLoad(path) -- Weld 形式の設定スクリプトを読み込む。内容：IDENT = value の代入；value は文字列、数値、テーブルリテラル；コメント対応；拡張子は任意。name->value テーブルを返し、エラー時は 0（KIT_CFG_ERR を立てる）。

</details>

<details><summary>English / 原文</summary>

KitConfigLoad(path) -- load Weld-format config script.
    File content: IDENT = value assignments; value is string,
    number or table literal; comments supported; any suffix.
    Returns table name->value, or 0 on error (KIT_CFG_ERR set).

</details>

## packages/zip/zip.wi

zip 库 -- 外部 zip 和 unzip 工具（Info-ZIP / PKZIP 谱系）的薄 WeLD 包装。zip 是 ...

<details><summary>日本語</summary>

zip ライブラリ -- 外部 zip / unzip ツール（Info-ZIP / PKZIP 系譜）の薄い WeLD ラッパー。zip は ...

</details>

### _zip_tool

`变量` · packages/zip/zip.wi:17

```weld
var _zip_tool = ""
```

（本声明前无文档注释）

### _unzip_tool

`变量` · packages/zip/zip.wi:18

```weld
var _unzip_tool = ""
```

（本声明前无文档注释）

### _ZipFindTools

`函数` · packages/zip/zip.wi:20

```weld
func _ZipFindTools()
```

（本声明前无文档注释）

### _ZipExec

`函数` · packages/zip/zip.wi:47

```weld
func _ZipExec(cmd)
```

（本声明前无文档注释）

### _ZipQ

`函数` · packages/zip/zip.wi:53

```weld
func _ZipQ(s) { return CHQuote() + s + CHQuote() }
```

（本声明前无文档注释）

### ZipCreate

`函数` · packages/zip/zip.wi:58

```weld
func ZipCreate(archive, files)
```

create or update an archive from a table of file paths
    (paths are taken relative to the caller's working directory);
    returns 1 when the archive exists afterwards

### ZipExtract

`函数` · packages/zip/zip.wi:81

```weld
func ZipExtract(archive, dir)
```

把归档解压到目录（缺失时创建）；目录随后存在时返回 1

<details><summary>日本語</summary>

アーカイブをディレクトリへ展開する（なければ作成）；その後ディレクトリが存在すれば 1 を返す

</details>

<details><summary>English / 原文</summary>

extract an archive into a directory (created when missing);
    returns 1 when the directory exists afterwards

</details>

### ZipList

`函数` · packages/zip/zip.wi:90

```weld
func ZipList(archive)
```

归档中的条目名，每条目一个（用 zipinfo -1；zipinfo 不可用时返回空表）

<details><summary>日本語</summary>

アーカイブ内の項目名、1 項目 1 件（zipinfo -1 使用；zipinfo がなければ空テーブルを返す）

</details>

<details><summary>English / 原文</summary>

entry names in an archive, one per entry (uses zipinfo -1;
    returns an empty table when zipinfo is unavailable)

</details>
