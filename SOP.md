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

## 6. 工作流程總則（2026-12-21，不向前追改）
### 6.1 判定：只留一檢
- 一檢 = 最後一行，sha512(除最後一行外全部正文) = 最後一行
- 二至五檢放棄：不可維護、不可識別過程、執行有歧義、無法驗證
- 孤兒值「舊一檢作廢」類：直接刪，不認

### 6.2 時間點：不向前追改
- 從 2026-12-21 18:30 起只留一檢
- 此前歷史不改、不刪、不重算，只作歷史留存
- 此後每條加時間點，追加寫入，不覆蓋歷史

### 6.3 txt：不湊行數
- 正文多長就多長，短就是短，不補空行湊 438 行
- 438 行是上一篇正文本身長度，不是規則
- 驗證：head -n -1 txt | sha512sum 必須等於最後一行

### 6.4 PDF：只用一個模板
- 模板文件：make_pdf12.py，已入庫
- 引擎 Typst，A4，邊距 2.5cm
- 字體 Noto Sans CJK TC，12pt
- 段距 leading 0.9em，spacing 1.2em
- 哈希附於正文後，長串每 32 字斷行
- 編譯加 --font-path ~/.local/share/fonts
- 不用 fpdf2，不另創模板

### 6.5 文件夾：三件套，一份 PDF
- txt + pdf + README.txt
- PDF 只留一份，名字和 txt 同名
- README.txt 只寫判定：文件、行數、一檢、Gist、驗證命令、狀態

### 6.6 發佈順序：固定
- txt 入庫 → 算一檢 → Gist → 文件夾入庫 → Release → Threads → README 表 → SOP 追加
- Gist = Threads = Release = 本地，才算閉合

### 6.7 README 表：7 列格式
- 日期 | 件 | 本文bytes | 一檢 | 三檢 | Gist | Release
- 一檢只寫短碼：前 8 + ... + 後 6
- 三檢寫 — 已放棄，不入，不留空，不塞長串
- Gist / Release 寫裸鏈接，Threads 放 Release 列第二行

### 6.8 執行原則
- 無可創製，執行規則就行
- 哈希是熔斷：算不出、驗不了、說不清，就斷掉，不再接回去
- 傻瓜結論顯而易見，能算、能驗、能閉合，才活得下來

## 2026-12-22 daily-9x9 閉合總結 — 2026-12-22 冬月十四
- 條目：2026-12-22_daily-9x9，txt 2333 bytes，一檢 b9deca6f...cf6b6b
- 生成到發行閉合用時：0:08:19（8.3 min），6888104 2026-12-22 03:29:43+08:00 → 5d42c98 2026-12-22 03:38:02+08:00；Release createdAt 2026-12-21T19:31:57Z / 北京 2026-12-22 03:31:57
- Release：v2026.12.22-daily-9x9，Assets PDF + txt
- Threads：https://www.threads.com/share/ENMyieay3

### 問題項 1：表插錯行，行跑到表外變散文本
- 現象：daily-9x9 行插在「冬月十三表」標題前，中間隔空行，表格斷開，GitHub 不認表內行。
- 解決：先刪錯位行，再緊貼冬月十四表最後一行「今日只收不發 4條」後插入，不留空行。驗證：grep + sed 前 30 行看行連續。
- SOP：插表行一律錨定上一行末尾插入，禁止插到下一表標題前；插完必須 sed 看連續性。

### 問題項 2：Release 只有 PDF，沒 txt
- 現象：gh release create 只傳了 PDF，Assets 缺 txt，截圖可見。
- 解決：gh release upload v2026.12.22-daily-9x9 <txt> --clobber，gh release view 核對 Assets 兩件。
- SOP：建 Release 必須一次傳 PDF + txt；建完立即 gh release view 核 Assets 數，不靠記憶。

### 問題項 3：README Release 欄是 —
- 現象：Release 建完，README 沒回填連結。
- 解決：python 替換該行 Release 欄 — → [tag](link)，commit + push。
- SOP：Release 建完 1 分鐘內回填 README，禁止先發 Threads 再回填。

### 問題項 4：Threads 沒回填 README
- 現象：Threads 發完，README 只有 Release，無 Threads 連結。
- 解決：Release 欄後加 <br>Threads: <連結>，格式照前幾條，commit + push。
- SOP：Threads 發完立即回填，格式固定：Release<br>Threads: ...

### 閉合檢查清單（以後每條照打勾）
- [ ] txt + 一檢 + PDF + manifest
- [ ] Gist = 本地
- [ ] README 表內行連續，無空行斷表
- [ ] Release Assets = PDF + txt
- [ ] README Release 連結
- [ ] README Threads 連結
