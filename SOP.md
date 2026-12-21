# 太一生水 SOP
## 0. 总规则
- 以原版 txt 为准，不动正文。
- manifest 必须跟 txt 对上，不另造新值。
- 一检是自指行，永不拿 sha512(全文) 去对一检。
## 1. PDF调用模板
- 来源只有一个：taiyi-sheng-shui-full-20261221/taiyi-sheng-shui-full-20261221.txt
- PDF只做呈现，不改原文、不补字、不删行、不重排。
- PDF生成后必须反向抽文本，与 txt 做 diff，有差即作废重出。
- PDF内必须保留第438行一检原文，不可省略。
## 2. Gist接口
- Gist完整ID：eae7001d0c93ea67f5c9c9dd52c4cacb
- 禁用短ID eae700。
- 更新用完整ID + PATCH API，txt 和 manifest 一起推。
- 验：gh gist view $GIST -f txt -r > ~/gist-check/gist.txt
- 验：diff ~/gist-check/gist.txt 本地txt 必须空
- 验：diff ~/gist-check/manifest.txt 本地manifest 必须空
## 3. 五检（还原初始规则）
- 一检：可验。sha512(BODY)，BODY = txt 去掉一检行后的正文，必须等于 txt 第438行，也等于 manifest 一检。
- 二检：未验证。初始规则无确定算法，不用。
- 三检：未验证。初始规则无确定算法，不用。
- 四检：未验证。初始规则无确定算法，不用。
- 五检：未验证。初始规则无确定算法，不用。
## 4. 判定
- 五检全过：通过，方可发布。
- 任一检不过：以 txt 为准，只修 manifest/Gist/PDF，不修 txt。
- 出现“旧一检作废”类孤儿值：直接删，不认。

## 5. 规则变更（2026-12-21 18:30 Asia/Shanghai，不向前追改）
- 从 2026-12-21 18:30 起：只留一检，唯一判定；二至五检放弃。
- 放弃原因：不可维护、不可识别过程、执行有歧义、无法验证。
- 不向前追改：此前已留痕的二至五检历史记录不改、不删、不重算，只作历史留存；此后不再写入、不再验证、不再使用。
- 此后判定只看一检：sha512(去一检行后正文) 必须等于 txt 第438行，也等于 manifest 一检。

## 5.2 入庫閉合（2026-12-21 19:xx Asia/Shanghai，不向前追改）
- 入庫：2026-12-21_今日只收不發_4條入庫.txt
- 一檢：c7f77a21014ce2ebd008dce15c2f549ef5cff2baaa7b78f43078e7fb62a6c8ca83b84d16bcf4d9badf45eb1a6078b9b8a61d6af8ae6900e94d8bd9330667af1f
- Gist：https://gist.github.com/taiiyang/7c61aa002bbd4c47699b3d9bd0a7934b
- 判定：txt 第438行 = 重算一檢 = Gist 內容，Gist = 本地，閉合。

## 5.3 修正（2026-12-21，不向前追改）
- 修正：不再固定 438 行。一檢 = 最後一行，sha512(除最後一行外全部正文) = 最後一行。
- 原因：上一篇 438 行是正文本身長度，不是規則。本篇短，不補空行凑行數。
- 本篇：2026-12-21_今日只收不發_4條入庫.txt，27 行，一檢 9d7f33c1c4e671d901e8b6891306ae6f68e2e8058b199a1dce471319206f98d8e81c6622ebbaf5c40fa282f8ad370ee070fcf2fb7d245759cd785da801862553
- Gist：https://gist.github.com/taiiyang/7c61aa002bbd4c47699b3d9bd0a7934b
- 舊哈希 c7f77a21 作廢，不認。

## 5.4 PDF 模板（2026-12-21，不向前追改）
- 模板：make_pdf12.py，已入庫 e21fa46
- 引擎：Typst，版式 A4，邊距 2.5cm
- 字體：Noto Sans CJK TC，12pt
- 段距：leading 0.9em，spacing 1.2em
- 哈希：附於正文後，長串每 32 字斷行
- 編譯：加 --font-path ~/.local/share/fonts
- 此後 PDF 一律套此模板，不用 fpdf2，不另創模板。

## 5.5 發布閉合（2026-12-21，不向前追改）
- 入庫：2026-12-21_今日只收不發_4條入庫.txt，27 行，一檢 9d7f33c1...
- Gist：https://gist.github.com/taiiyang/7c61aa002bbd4c47699b3d9bd0a7934b
- Release：https://github.com/taiiyang/taiyi-sheng-shui/releases/tag/v2026.12.21-4tiao
- Threads：https://www.threads.com/share/Gy7V_w8I8
- 判定：Gist = Threads = Release = 本地，閉合。
