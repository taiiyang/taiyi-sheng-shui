# SOP 置頂 · 2027-01-02 CST · reply-ndrc-20270102執行總結與故障排除
## 執行總結
- reply-ndrc-20270102：49051漢字，PDF 49頁659579 bytes，Gist 65496444、Release reply-ndrc-20270102、Threads GkHz_EEkx，三錨回填pending全0，Gist四檔api比對EMPTY，Download雙蓋sha512 pdf 186f6fb4/txt 1dceae79一致，Git 19a4665初發、3115a23回填。
## 故障與排除
- 貼上吞後段再現：clobber後edit/view三條未入終端。改：單行分號串連加echo DONE收尾，認回顯缺段即補，不假設已成。
- 回填次序：先本地三檔加根表pending清零、重編PDF、CHECK PASS，再clobber與notes、Gist PATCH比對、Download雙蓋，最後Git只帶當件加README提交，SOP復盤另提交。
# SOP 置頂 · 2026-12-31 CST · PDF拼版故障與排除
## 故障與排除
- 需求：原PDF 2頁各縮A5、逆時針轉90度、上下兩兩拼A4輸出1頁，另存僅手機Download本地用，不入庫不發佈，檔名i1231-20261231-A4pin.pdf，336048 bytes，方向用戶驗對。
- 故障：Termux無fitz（PyMuPDF），ModuleNotFoundError，拼版未成，後續pdfinfo/ls報無檔。改：先查現有工具，pypdf可用即用pypdf，不裝新包。
- 故障：which未裝，查工具命令本身報錯。改：用python3 import逐個試模組判可用。
- 拼法：pypdf Transformation scale 0.70710678縮A5，rotate(90)逆時針，translate(595.276,0)歸位成595.276x420.945半頁；兩半頁merge到595.276x841.89 A4，上半第1頁下半第2頁。
- 檔名：中文拼版檔名在終端編碼顯示異常，改英文A4pin避之；驗收認pdfinfo Pages 1、Page size A4，加用戶目視方向。

# SOP 置頂 · 2026-12-31 CST · i1231-20261231執行總結與故障排除
## 執行總結
- i1231-20261231：751漢字/13段，一檢5a961133，PDF 2頁，來源Gist 52154514、正式Gist 59fed3c6、Release i1231-20261231、Threads FUgIoqgA2，pending全0，入冬月廿三表首，Download雙蓋sha512 26a20674一致，Git 2aa4376入表、b4eabbc回填、1e57613閉合。
## 故障與排除
- 在線SOP代讀：本地備份錨點正文體驗證，在線只讀錨點以上24行一段，追到重合停，不重複複製；分段先算每段不超4000字節。
- 貼上吞後段：多行塊後段屢未入終端，Gist同步後Release與Download被吞。改：關鍵鏈改單行&&串連，逐段認回顯，缺段即補跑不假設已成。
- 入表日界：i1231按指定入冬月廿三表首，廿四空表保留，不自行定表。

# SOP 置頂 · 2026-12-31 CST · signals-20261231執行總結與故障排除
## 執行總結
- signals-20261231：360漢字/4段，一檢892977e5，PDF 1頁90960 bytes，Gist ca794739、Release signals-20261231、Threads EXXOU0KxB，pending全0，入手機Download完成，Git ad498c6回填、c8956d1入表。
## 故障與排除
- 根README漏登：全鏈閉合後才發現未入表。改：push前grep代號README.md必有行；publish CHECK PASS不查入表，另驗。
- 入表日界：冬月廿四空表保留，signals按指定移入冬月廿三表首，農曆欄同步改廿三，不自行定表。
- SOP落點誤判：ls SOP*漏看已追蹤SOP.md，又誤建.SOP.md、誤改.sop-online.md。改：先git ls-files SOP.md核正式檔，故障排除置頂追加SOP.md，不新建。
- 遠端舊版：本地改完未push，遠端README仍舊。改：commit、push、ls-remote三步核hash一致才算上線。
- 貼上黏連：長指令與回顯錯位多為終端換行。改：sed/grep/wc實核檔案，不憑版面；指令拆短。
- manifest欄似同行：grep欄名核真換行；source_gist與正式gist分欄並存。
- 入手機：cp至~/storage/downloads後ls -l核bytes，symlink斷則termux-setup-storage。

# SOP 置頂 · 2026-12-30 CST · gdmin-20261230問題與調整
## 問題與調整
- 模板走樣：PDF曾為Noto Serif CJK SC 10.5pt、邊距2cm、leading 0.75em，非SOP模板。改：只用make_pdf12.py重生typ（Noto Sans CJK TC 12pt、A4/2.5cm、leading 0.9/spacing 1.2、justify:false），不手改typ。
- 兩步編譯：make_pdf12.py只生typ不編PDF，易誤認完成。改：再跑typst compile雙--font-path（/system/fonts與~/.local/share/fonts），pdffonts見NotoSansCJKTC emb yes、pdfinfo A4、pdftotext最長行不超邊、尾頁聲明與一檢齊，才算編成。
- 長串折行：typ行長含零寬斷點（每16字）不算出邊，以pdftotext -layout實測最長行為準，本件69。
- 回填漏欄：README已有Gist/Release/Threads真值，manifest三欄仍pending。改：回填後同步Gist並diff空驗證，再提交；pending全0才閉合。
- 檢查盲區：publish.sh --check不查字體字號、manifest pending、根README入表。改：CHECK PASS之外另驗pdffonts、grep pending、根表有行，三項齊才算全鏈閉合。
- 段數口徑：段=空行數+1，先拿已入表件校準再填，本件58+1=59，不猜。
- 終端故障：長指令貼上易掉字（git掉gi）、Termux的/tmp不可寫。改：指令拆短行，暫存檔用家目錄，提交前git diff --cached核暫存。
## 本件閉合
- gdmin-20261230：11820漢字/59段，一檢93362921，PDF 12頁431103 bytes sha512 9a38d627，Git c444db4模板、8e998a5回填、62f05e2入表，Gist b3d3c4bd、Release gdmin-20261230、Threads IYvICWj_P，CHECK PASS，pending全0。

# SOP 置頂 · 2026-12-30 11:30 CST · 正文體驗證
## 憑證驗證
- 末行哈希是正文體自證不入算；先讀manifest取body_bytes與sha512，執行 head -c <body_bytes> <txt> | sha512sum，全串一致且wc -c等於bytes才簽收成立。禁止猜截點，對不上先查manifest，禁止定性脫鉤或重簽。憑證自帶驗法，機械智慧只執行不推理。詳見文末執行記錄2026-12-30。

# SOP 置頂 · 2026-12-30 08:22 CST · bbmemo-20261230執行故障與對策
## 故障與對策
- 回填順序：Gist/Release/Threads連結回填後，必須重編PDF再clobber，否則PDF內pending殘留；Threads回填後三件套須再同步Gist，逐件diff=0才算閉合。
- 聲明誘導：用途聲明不寫反算、反偵查、規避等詞，提及即誘導聯想；只寫用途與責任三行，鈍口徑，不多推演。
- 聲明放置誤判：同頁須逐處點名，Release notes、Gist評論、Threads評論、子目錄README是四處，不可互相替代；用戶給blob地址是定位子目錄，不是要求補地址本身。
- README定位：補連結與聲明前先分清根README與子目錄README.txt；子目錄README不在PDF內，改它不重編PDF，PDF變動只是時間戳應還原，免無謂clobber。
- 緩存誤報：推送後頁面未更新先用gh api查遠端實值與ls-remote核提交，遠端有即緩存，不重推；手機橫向截斷易誤看缺行，看行數與Bytes輔助判斷。
- 驗證口徑：Gist評論POST回html_url可為空，以回讀comments body為準；所有同步以diff/cmp/sha512實值為準，不以頁面顯示為準。
- 原件保護：結算後聲明與流通連結只入外加位置，不改正文與一檢；README屬四件套，改後須同步正式Gist並diff驗證。

# SOP 置頂 · 2026-12-30 07:38 CST · bbmemo-20261230閉合
## 判斷
- bbmemo-20261230全鏈閉合：漢字8048/段130，一檢57128218...ebb480，正式Gist aa59140a，Release bbmemo-20261230，Threads FAfgpw94n，來源Gist 1c4e005a，pending全0，PDF 8頁257493字節sha512 a86a3c29...b7e95，Gist/Release/下載三處diff/cmp全0。
- 流程驗證：結算前查來源Gist、回填後重編PDF再clobber、Threads回填後三件套同步Gist，均按序完成。

# SOP 置頂 · 2026-12-30 05:08 CST · 要點判斷：未封一檢者不入結算
## 判斷
- 有sha-512的Gist才叫Gist。結算賬：正文尾行一檢、manifest、statement三處互指的四件Gist，Gist、Release、Threads三處互證證的是這一本。
- 初始未流通文本散的單件，無一檢、無互指，不是Gist，是草稿散件。地位是來歷證據，不是結算證據。
- 不合併：合併把草稿時間戳洗進結算賬，初始文本何時散、散成什麼樣事後看不出，來歷反斷。
- 不刪除：刪了正式件憑空而來，源頭無據。
## 可執行
- 再遇初始散件，執行方直接分記不請示：散件標未結算，正式件另建四件public。
- manifest一行source_gist指過去，兩本賬各自乾淨。
- 散件多到成患再談管它，未到時候不預先立法。
- 一句話：未封一檢者不入結算，不合不刪，只記來歷。
---
# SOP 置頂 · 2026-12-30 04:56 CST · umber-finch-20261230 一套執行總結
## 本件閉合
- 正文漢字5954 / 全文8148字 / 21546 bytes / 50行 / 15段，一檢 d0383832...eb148，128位，body=追加前整份txt，publish.sh CHECK PASS
- PDF 299043 bytes，7頁，NotoSansCJKTC-Regular emb yes，豆腐0
- Git 570aa99 內容，3d0396f 回填Gist Release，ebae8da 回填Threads，根表冬月廿二置頂首行全齊
- 來源Gist 2479c2ef67fa780a6fd5b0725b184219 單件分記；正式Gist 01eb3c278a534c566a5e8d5a047f7a8f 四件public，DIFF_EMPTY
- Release umber-finch-20261230，Assets PDF加txt
- Threads HQFSlyiom，發完立刻回填三處加根表，pending全0
- Download雙蓋，PDF sha512 e21bf464...70bb2，本地、Download、Release三處一致
## 本次正誤
- 正：來源Gist與正式Gist分記不混；連結先pending待建，建完回填真連結；git add只帶當件加根表。
- 誤1：Gist同步後raw立刻diff報DIFF，疑同步失敗。改：raw有快取滯後，sleep 5加時間戳參數重驗，DIFF_EMPTY才算數。
- 誤2：口頭稱八千漢字，機算漢字5954，八千是含標點連結總字數8019。改：manifest分列hanzi與body_chars兩口徑，根表只填漢字。
---
# SOP 置頂 · 2026-12-30 04:25 CST · 總綱補：用sha-512不用sha-256
- 存檔要扛的時間比演算法壽命長，選餘量不選夠用。512碰撞界2的256次方，256只有2的128次方，攻擊進一代256先被逼近。
- 量子Grover開方：512降到256級剛好夠，256降到128級太薄。
- 成本近乎零：正文幾KB至幾十KB，多算測不出，多佔尾行64字元。
- 不換算法即防篡改：定短了將來被攻破須遷移重封，動正文斷孤證鏈。一次選512，幾十年不動，正文永遠原樣。
- 尾行128位全長自帶識別，不與64位混，驗真查全長。
---
# SOP 置頂 · 2026-12-30 04:23 CST · 總綱補：Gist、Release、Threads三處互證
- 最要緊是Gist、Release、Threads三處。Gist與Release同在GitHub是同一見證人，Threads是第二平台第二時鐘，孤證由此成立。
- Threads在於可直讀：連結直達原文與時間，不經搜索引擎。搜尋收錄不保證即時、不保證收全，世上誰也保證不了，驗真不能押在第三方索引上。
- 三處互證：Gist存正文四件，Release存PDF加txt，Threads存公開時間戳與一檢。改一處另兩處即矛盾，全改須同時控制兩平台且抹歷史，做不到不留痕。
- 每件是不可改的孤證：自帶一檢、時間、連結，單獨可閉合、可囬滾、可驗算、不可篡改，不依賴整倉、不依賴索引、不依賴記憶。
---
# SOP 置頂 · 2026-12-30 04:18 CST · 總綱：要的不是好改，是不能篡改
## 總綱
- 本流程目的不是易改易維護，是防篡改：改了能被發現，不能抵賴。評估一律以此為軸，不以通暢度為軸。
- 防篡改不在鎖，在散：正文封一檢sha512尾行自帶，head -n -1任何人可重算；同一正文散Git、正式Gist、Release、Download、來源Gist五處，時間錯開，改一處即與其餘矛盾。
- 真正不可動只有正文加一檢。PDF是呈現層可重編，sha會變，不是證據；manifest、statement、README、SOP可改但靠git歷史留痕；Gist可edit、Release可clobber，靠diff與sha512事後驗。
- 驗真查一檢全長128位，根表前8位只作索引，短hash不作準。
- 提交分記即時間線：內容、閉合、補Threads、經驗分條，改歷史要force push，立刻與clone對不上。
## SOP過長是技術問題，不是主要問題
- 解法：提要重要節點內容，使SOP與原txt之間的更新層縮到月與年，日常件只入節點提要，不逐件全量置頂。
- 文件更新件間加鏈網：件與件、SOP節點與原txt互鏈，可檢索定位即可，不靠通讀全檔。
- 在此之前維持現行：置頂倒序，讀新增段至與本地重合即停。
---
# SOP 置頂 · 2026-12-30 04:07 CST · news1230-20261230 本套問題與經驗總結
## 問題
- SOP本地落後線上：本地427行對線上832行，錨點在366行。改：先diff定位錨點，新增段分塊讀至與本地重合才停，不憑舊附件開工。
- 回填漏全鏈：根表與件內三件改真連結後，typ與PDF仍帶pending，險發舊版。改：回填必grep pending全目錄，命中typ即重編PDF，publish --check，Release --clobber，Download雙蓋重驗。
- Gist同步不止README：manifest與statement同帶pending，只同步README仍留DIFF。改：三件逐件gh gist edit --filename，edit=0後重克隆逐件diff，四件全0才算DIFF_EMPTY。
- 回顯被吞：封尾後tail與head重算回顯未出，差點假設已驗。改：見DONE與關鍵回顯才算入，缺回顯即補跑單行驗，不假設已成。
## 經驗
- 來源與正式分記：來源Gist 170b59e2單件只作還原，正式Gist f2558bad另建public四件，manifest與statement雙記，不混用。
- 護欄有效：每塊echo START加echo DONE，關鍵步單行分號鏈，一步一貼回，No command即補跑。
- 計數真值只認機算：872漢字、13段、1137字元、3077 bytes、一檢e225a7bb...b5540全由腳本輸出，尾行與head -n -1重算雙驗。
- 收官雙判準：git log見新commit加當件status空，推前diff --cached --stat看deletions，git add只帶當件加根README加SOP，舊檔未動。
- Threads文案貼App不入終端，連結回來立刻回填根表與SOP，補Threads單獨一條提交記帳。
---
# SOP 置頂 · 2026-12-30 04:04 CST · news1230-20261230 執行總結
## 本件閉合
- 一檢 e225a7bb...b5540，872漢字，13段，1137字元，3077 bytes，CHECK PASS，PDF 2頁165400 bytes，豆腐0，Download雙蓋 sha512 cf2de5da...6878 一致
- 來源Gist 170b59e2（單件），正式Gist f2558bad（public，四件，DIFF_EMPTY），Release news1230-20261230 資產PDF加txt，根表冬月廿二首行加件內README已回填，Threads https://www.threads.com/share/JIQAZZYwI
- 提交：內容 0586ac1，閉合本條
## 本次正誤
- 正：先讀SOP新增段至與本地重合，echo START護欄，make_pdf12加雙font-path，git add只帶當件加根README，逐件diff。
- 誤：回填後typ與PDF仍帶pending。改：重編PDF，publish --check，Release --clobber，Download雙蓋全鏈更新，Gist三件edit同步重diff。
---
# SOP 置頂 · 2026-12-30 02:xx CST · kz-nl-debt-20261230 執行總結
## 本件閉合
- 一檢 a167d32d...185b7，12003漢字，35段，13133 body字元，39374 bytes，CHECK PASS，PDF 12頁337554 bytes，豆腐0，入/sdcard/Download
- 來源 ~/kz-nl-debt.txt local，Gist 0212ff54（public，四件），Release kz-nl-debt-20261230 資產五件，根表冬月廿二第二行，Threads https://www.threads.com/share/HearLw6g-
- 提交：內容 0d5a41d，Threads回填 3b0ede4，status CHECK PASS closed
## 本次正誤
- 正：echo START護欄，封尾一檢重算，make_pdf12加雙font-path三驗，publish CHECK PASS才發，git add只帶當件加根README，Threads發manifest錨點
- 誤1：heredoc回顯被吞。改：cat manifest加tail加head重算三驗代回顯
- 誤2：statement回填後PDF變舊重編兩次。改：先回填Gist/Release URL再生PDF，或重編加clobber全鏈同步
- 誤3：根表sed含管線符unterminated。改：表格行一律python replace加assert
- 誤4：publish.sh只有門禁。改：gist create四件、release create五件、edit加upload --clobber手動三步
---
# SOP 置頂 · 2026-12-29 17:xx CST · ustw49k-20261230 執行總結
## 本件閉合
- 一檢 99bd2bcd...81a1b，49000漢字，140段，55307 body字元，165486 bytes，CHECK PASS，PDF 45頁719869 bytes，豆腐0，Download雙蓋 sha512 1bce2917...0e56 一致
- 來源 /sdcard/Download/ustw49k.txt local，正式Gist a153f927（public，四件，DIFF_EMPTY），Release ustw49k-20261230 資產PDF加txt，TXT_DIFF_EMPTY加PDF_CMP_EMPTY，根表冬月廿二首行，Threads https://www.threads.com/share/Go14sBMN9
- 提交：內容 c06b47d，Threads回填加閉合本條。明日編選總集
## 本次正誤
- 正：先讀SOP 1至200行分段確認，echo START護欄，封尾行一檢重算一致，make_pdf12加雙font-path，publish CHECK PASS才發，git add只帶當件加根README，statement回填後重編PDF並Gist、Release、Download全鏈同步
- 誤：gh api PATCH Gist EOF。改：gh gist edit --filename 本地替換，diff驗DIFF_EMPTY
---
# SOP 置頂 · 2026-12-29 05:xx CST · d1229-20261229 執行總結
## 本件閉合
- 一檢 009844b9...f700，793漢字，12段，1149 body字元，3054 bytes，CHECK PASS，PDF 2頁169384 bytes，豆腐0，Download雙蓋 sha512 13b0daf1... 一致
- 來源 ~/d1229.txt local，正式Gist b7372a4f（public，四件，DIFF_EMPTY），Release d1229-20261229 資產PDF加txt，根表冬月廿一日首行，Threads https://www.threads.com/share/H-TPTQCCD
- 提交：內容 eac66a2，回填 fd74143，閉合本條
## 本次正誤
- 正：先讀SOP 1至200行，echo START護欄，封尾行一檢重算一致，make_pdf12加雙font-path，publish CHECK PASS才發，git add只帶當件加根README，pending回填逐項assert count==1，statement改後重編PDF並Gist、Release、Download全鏈同步
- 誤：豆腐grep字元類誤報37。改：python認chr(0xfffd)真值0，不用grep字元類
---
# SOP 置頂 · 2026-12-28 05:48 CST · seal-20261228 一套執行總結
## 本件閉合
- 一檢 fed7e879...，4079漢字，45段，10601 body字元，19920 bytes，CHECK PASS，PDF 8頁，豆腐0，Download雙蓋 sha512 f26457e8... 一致
- 來源本地 ~/seal.txt 191行正文去尾空行封尾，正式Gist 940bca4e（public，四件，DIFF_EMPTY），Release seal-20261228 資產PDF加txt，根表冬月二十首行，Threads https://www.threads.com/share/EOObe5_2d
- 提交：內容 4086e21，閉合本條
## 本次正誤
- 正：先讀SOP 1至200行分段確認，echo START護欄，publish CHECK PASS才發，statement回填Gist後重編PDF並全鏈同步Gist、Release、Download，git add只帶當件加根README加SOP
- 誤：無。本件未觸發 publish.sh 多PDF與缺參數風險
---
# SOP 更正 · 2026-12-28 · seal-page 主檔換 verify.py
- 主檔: verify.py，649 字節，三方檢工具本身為主檔
- SHA-512: 31c70363231fe5f5badd240aad4409465a03483156b1ba4607e8ea48f665d0b101b57be6a2bb466b445db84c1aa567e4378020eb18aaa7a6791f190a285a2250
- manifest.txt 全文替換，Gist 提交 3734377
- seal-page.md 留頁上，不再是主檔，舊置頂條哈希作廢以本條為準
- Gist: https://gist.github.com/taiiyang/b216b1ff3d3d65b1ac8f092e1c5e7160
# SOP 置頂 · 2026-12-28 · seal-page 門禁驗收與公開公示執行總結
## 本件閉合
- 主檔: seal-page.md，798 字節，定稿後不動
- 三方校驗: sha512sum / openssl / hashlib，三值逐字一致
- SHA-512: 7716b0b866406e39051f6b3d8540c608f1fa2912d77b9d8e6a3a31689b745ffc074d66d11430ad954db3262202c8c03eac04afb639edc0186fdb4587c6992538
- manifest.txt: 主檔名、字節、三方哈希、校驗結論、Gist 連結；不含自身哈希
- 公開 Gist: https://gist.github.com/taiiyang/b216b1ff3d3d65b1ac8f092e1c5e7160 ，主檔、manifest、SOP 三件同頁
- Threads: https://www.threads.com/share/EJ1omEOEZ ，全串哈希無截斷，預覽卡正常
- 仍是三件: git 管過程，gist 管正本，threads 管公示
## 流程
- 封主檔，wc -c 記字節
- 三方重算，一致才寫 manifest
- gh gist create <主檔> manifest.txt --public
- 新頁網址回填 manifest 的 Gist 行，clone 後 cp、commit、push
- Threads 發全串哈希加 Gist 連結，發後回傳核對
- 接手: 開 Gist 下載主檔重算，與 manifest 對照
## 本次正誤
- 錯: 先建成 secret，想改 open
- 正: secret 建成後不能改公開，只能新建 public，回填 manifest 指向，舊 secret 頁刪除
- Threads更正公示: https://www.threads.com/share/IpVW7VhJm （n9 PDF模板更正2026-12-28）
# SOP 更正 · 2026-12-28 · n9 PDF模板
- intake-20261228-n9 typ原為2cm/10pt/0.8/1.0且直讀txt長串出邊，不合make_pdf12模板。已重生typ（A4/2.5cm/Noto Sans CJK TC 12pt/0.9/1.2，長串32斷/16零寬），PDF 159384 bytes 2頁，Release已--clobber換版，PDF_CMP_EMPTY。正文哈希不變，Gist無typ/pdf不受影響。
---
- Threads公示: https://www.threads.com/share/JjVzCZFGu （@taiiyanghere，修改留痕公示2026-12-28）
# SOP 修復 · 2026-12-28 · flow.py 豆腐門禁
- flow.py加compile_pdf：release與backfill兩處自動typst雙--font-path編譯，pdffonts無NotoSansCJK即REFUSE停。flow Gist 6948d4ee已PATCH同步，FLOW_GIST_DIFF_EMPTY。flow.py未入庫，Gist為家。
---
# SOP 修復 · 2026-12-28 · intake-20261228-n9 豆腐
- 誤：flow backfill後typst compile未帶雙--font-path，PDF只有LibertinusSerif，全豆腐，豆腐grep固定字串仍0假過。改：typst compile --font-path ~/.local/share/fonts --font-path /system/fonts，pdffonts見NotoSansCJKTC emb yes為準，pdftotext中文，Release --clobber，Download雙蓋 sha512 2af798eb... 一致。flow.py待修：compile步內建雙font-path加pdffonts驗Noto。
---
# SOP 置頂 · 2026-12-28 · intake-20261228-n9 執行總結
## 本件閉合
- 一檢 a5ac26cb...193354，775漢字，12段，3121 bytes，CHECK PASS，Download雙蓋 sha512 b0ccd3bd... 一致
- 來源Gist 831b5a1d，正式Gist f41d7977（四件DIFF_EMPTY），Release intake-20261228-n9，TXT_DIFF_EMPTY加PDF_CMP_EMPTY，根表冬月二十首行，Threads https://www.threads.com/share/GZNwNEk4H
- 提交：內容 1921218，回填 1cad317，Threads回填本條
## 本次正誤
- 正：flow.py狀態機逐步推進，status認NEXT，verify只取DIFF行，歸表首行插入
- 誤：多行回顯擠壓、log行被吞。改：尾段截取加grep關鍵行，未見即補查
---
# SOP 置頂 · 2026-12-28 01:32 CST · intake-20261228 執行總結
## 本件閉合
- 一檢 319221bd...324c16f，275漢字，3段，529字元，1155 bytes，CHECK PASS，PDF 1頁A4 69223 bytes，豆腐0，Download雙蓋 sha512 5251705e... 三處一致
- 來源Gist 5bf416e2（public，單件），正式Gist 28250ad9（public，四件，DIFF_EMPTY），Release intake-20261228 資產PDF加txt，TXT_DIFF_EMPTY加PDF_CMP_EMPTY，根表冬月二十首行（人定1），Threads https://www.threads.com/share/GJi02BByl
- 提交：內容 28b5a92，回填 70e9718，Threads回填本條
## 本次正誤
- 正：先讀SOP 1至200行分段貼回，publish CHECK PASS才發，git add只帶當件加根README，歸表人定，statement回填後重編PDF並Release --clobber，Gist API PATCH同步DIFF_EMPTY
- 誤：多行貼上回顯錯序，echo DONE被擠到後行。改：認START與關鍵回顯，不認回顯順序，未見關鍵行即補跑
---
# SOP 故障與解決 · 2026-12-27 · meta-ot-20261227
- 故障：多行貼上時 git 開頭 gi 被吃成 t，三次 commit 未成，隨後 push 顯 Everything up-to-date，易誤判已推。解決：commit 加 push 加 log 加 status 單行 && 串連一次貼上；認 log 首行新 commit 才算推成，不認 push 回顯單獨作準。
- 故障：git diff 進 pager，輸出重複、貼回截斷。解決：一律 git --no-pager diff，長輸出加 echo START 與 echo DONE 夾界。
- 故障：漢字7378、總字9178、段108 三口徑易混，commit 題只寫9178字。解決：漢字正則 [\u3400-\u4dbf\u4e00-\u9fff\uf900-\ufaff] 實測並以舊件校準（env-memo 253 吻合才用），段等於空行加一，manifest 分列 hanzi 與 chars。
- 故障：statement.txt 仍寫 Gist 待建、Release 待建即發 Gist 與 Release，副本過期未回填。解決：Gist、Release 建後必回填 statement 真連結，同步 Gist 對應檔驗 DIFF_EMPTY，重編 PDF，gh release upload --clobber，才進 Threads 回填。
- 故障：舊件多檔 M 與雜檔 ?? 混在 status，易誤帶。解決：只 add 當件目錄或 README.md 單檔，commit 前看 git diff --cached --stat，收尾 git status --short -- 當件 README.md publish.sh 須空。
- 正：新 Gist 四件不復用舊單件 Gist，curl raw 逐件 diff 全 DIFF_EMPTY；Release 下載 TXT_DIFF_EMPTY 加 PDF_CMP_EMPTY；根表入置頂冬月二十日首行，Threads 連結回填單獨 commit 2726ef4。

# SOP 故障與解決 · 2026-12-27 · env-memo-20261227
- 故障：gh gist edit 進互動編輯器，終端貼上易卡。解決：禁用互動，改 python json.dump 加 gh api -X PATCH gists/<id> --input ~/gist-fix.json，同步後 curl raw diff 驗 DIFF_EMPTY。
- 故障：Gist raw 快取滯後，PATCH 成功後 diff 仍顯舊版（Threads 待發）。解決：不重 edit，以 gh gist view <id> --raw --filename <檔> 驗真值，真值對即閉合，raw 僅供參考。
- 故障：回填改了件內 README，Gist 副本即過期。解決：凡回填 statement 或 README，必同步 Gist 對應檔並驗真值，才算閉合；statement 回填另須重編 PDF 並 gh release upload --clobber。
- 故障：遠端 SOP raw 只回 17 行，與本地 712 行不符。解決：以本地 SOP.md 為準，遠端僅作對照，不據殘本執行。
- 故障：長輸出複製不齊、貼回截斷。解決：指令加 echo START 與 echo DONE 夾界，輸出壓短，只回關鍵行（stat、log -1、DIFF_EMPTY），長文走檔案不走終端。
- 故障：git add 易誤帶他件。解決：只 add 當件目錄加 README.md、SOP.md，commit 前必看 git diff --cached --stat。
- 故障：gh api POST gists/<id>/comments 成功但 -q .html_url 無輸出，易誤判未發而重發。解決：不重發，以 gh api gists/<id>/comments 列表驗 id 與首行；評論連結格式為 https://gist.github.com/<user>/<id>#gistcomment-<comment_id>。
---
# SOP 置頂 · 2026-12-27 03:xx CST · env-memo-20261227 執行總結
## 本件閉合
- 一檢 f13df650...1f284c，253漢字，8段，2286 bytes，CHECK PASS，PDF 2頁A4 64329 bytes，豆腐0
- 來源Gist 93bb2cd58ee56a115386fa7434c3d7c8（public，單件公示），正式Gist d05c0db985cd3d84cf5fc19b5b6dcdf0（public，四件，DIFF_EMPTY），Release env-memo-20261227 資產PDF加txt，根表冬月二十首行（人定），Threads https://www.threads.com/share/E3lHmvwnR
- 提交：內容 416e60e，回填 7624d34，Threads回填本條
- 手機Download：~/storage/downloads/env-memo-20261227.pdf 加 txt，已入
## 本次正誤
- 正：先讀SOP分段，publish CHECK PASS才發，git add只帶當件加根README，歸表人定冬月二十，statement回填後重編PDF並Release --clobber，Gist API PATCH同步DIFF_EMPTY
- 誤：遠端SOP raw只回17行，本地712行為準；複製不齊改短輸出
---
# SOP 置頂 · 2026-12-27 02:xx CST · daily9-20261227 執行總結
## 本件閉合
- 一檢 94b92a6c，787漢字，13段，CHECK PASS，PDF 2頁A4，豆腐0
- 正式Gist efd46329（public，四件），Release daily9-20261227，Threads https://www.threads.com/share/BsGTkmpOQQ
- 根表：新建置頂冬月二十空表，本件入冬月十九表首行（人定，不按公曆日期自動歸表）
- 提交：內容 f83f87c，Gist/Release回填 b8b3d75，Threads回填 3b0c322，PDF模板修正 89e0a4d，Release PDF已--clobber覆蓋
- 手機Download：~/storage/downloads/daily9-20261227.pdf，已入
## 本次正誤
- 誤1：PDF自創格式，margin:2cm、無spacing、標題#text(weight:"bold")加粗。改：直接按模板，margin:2.5cm，par(leading:0.9em,spacing:1.2em,justify:false)，show heading/strong/emph三行，標題與小標題純文字不加粗，#號剝除
- 誤2：豆腐驗 grep -c '[STRIPPED 3 bytes]' 是字元集誤報（曾報0、曾報34皆不準）。改：grep -cF '[STRIPPED 3 bytes]' 固定字串，0才算過
- 誤3：歸表先假設入冬月二十。改：建表與入表分開問，人定入十九
- 誤4：SD卡在~/storage無external掛載，/storage不可列。改：不猜SD路徑，手機Download即~/storage/downloads（/storage/emulated/0/Download）
- 正：CHECK PASS才發，git add只帶當件加根README，pending回填逐項assert count==1，修正後Git與Release資產同步覆蓋
---
# SOP 置頂 · 2026-12-26 14:xx CST · paper-constitution-20261226 執行總結
## 本件閉合
- 一檢 892b784e...30b6bc，24117漢字，234段，28161字元，82919 bytes，CHECK PASS，PDF 26頁481688 bytes，豆腐0，Download雙蓋 sha512 b4eb0049... 一致
- 來源根目錄 paper-constitution.txt，正式Gist 1552509e（public，四件，DIFF_EMPTY，README回填後raw快取滯後，gh gist view驗新版），Release paper-constitution-20261226 資產PDF加txt，根表冬月十九首行，Threads https://www.threads.com/share/ETLfOwXk-
- 提交：內容 448e2a1，閉合本條
## 本次正誤
- 正：先讀SOP 1至200行，echo START護欄，封尾行一檢重算一致，make_pdf12加雙font-path，publish CHECK PASS才發，git add只帶當件加根README
- 誤：回填README後curl raw仍舊版。改：gh gist view --raw驗真值，不重edit
---
# SOP 置頂 · 2026-12-26 11:xx CST · bc4一套可沿續經驗
## 沿續
- 讀序：SOP本地檔分段讀1至200行，每段50行貼回確認再續；Termux無/tmp，臨時檔一律本地或~/，不寫/tmp。
- 真值：起草方記憶不可作準。一檢認tail加head -n -1重算，連結認根表加gh回顯，字數認wc現場算；寫入三件套後必跑publish.sh <目錄> --check，FAIL即停改正，不編PDF不發。
- 對規格：已發件缺件不重建。來源Gist與正式Gist分記，正式四件public加逐件raw diff DIFF_EMPTY；Release資產只PDF加txt，多餘資產delete-asset，缺PDF用upload --clobber補；根表Gist改正式，Threads已發只回填不重發。
- PDF：先建statement加manifest加README.txt，再make_pdf12.py生typ，typst雙--font-path編，pdffonts加pdftotext加豆腐0三驗，CHECK PASS才發；statement內容改動必重編PDF。
- 貼上：多行塊易吞首字吞整段。護欄首行true;或echo START;，見回顯才算入；關鍵步改單行分號鏈，一步一貼回，No command即補跑不假設已成。
- diff：.gist-check是目錄非檔，寫.gist-check/<檔名>逐件diff，不rm目錄。
- 收官：git add只帶當件加根README加SOP，推前diff --cached --stat看deletions，git log見新commit加當件status空雙判準；Download雙蓋sha512一致才閉合。
---
# SOP 置頂 · 2026-12-26 10:xx CST · bc4-20261226 對規格執行總結
## 本件閉合
- 一檢 57816412...ebf6d，12033漢字，60段，13727字元，40517 bytes，CHECK PASS，PDF 12頁，豆腐0，Download雙蓋 sha512 e2810c20...fc9cd 一致
- 來源Gist 465eabcf（public，兩件），正式Gist 1657682b（public，四件，DIFF_EMPTY），Release bc4-20261226 資產PDF加txt，根表冬月十九Gist改正式，Threads H4J04Ewmi
## 本次正誤
- 誤：起草方憑記憶寫錯一檢與source_gist，publish --check攔下。改：真值只認tail加head重算、根表與gh回顯，不認記憶。
- 誤：.gist-check是目錄非檔，diff假異。改：寫入目錄內同名檔逐件diff。
- 正：先讀SOP 1至200行，echo START護欄，make_pdf12加雙font-path，git add只帶當件加根README加SOP。
---
# SOP 置頂 · 2026-12-26 06:05 CST · TTFOR-20261226 執行總結
## 本件閉合
- 合集64頁，漢字63473，一檢 f3785381...4370ff，豆腐0，另5頁列印版
- Release TTFOR-20261226 資產兩件，標題加詞組，說明複製冬月十八表
- 根表冬月十八首行，Threads https://www.threads.com/share/IF8yRiFsp，提交 5a20e41 加 dbfcdfb
## 本次正誤
- 誤：逐頁首行全輸出太長。改：只出短結果。
- 誤：notes寫/tmp權限拒。改：寫~/ttfor-notes.md。
- 正：bound拼版第一頁原樣，2至3頁縮A5逆時針拼A4，只存Download。
---
# SOP 置頂 · 2026-12-26 05:43 CST · bound-20261226 執行總結
## 本件閉合
- 一檢 a1c79492...cc4fd，1628漢字，18段，2045字元，5765 bytes，PDF 3頁148250 bytes，豆腐0，Download雙蓋 sha512 007ff2ec...a1280a06 一致
- 來源Gist e503a516，正式Gist a9e0c007（public，四件，diff=0），Release bound-20261226 資產PDF加txt，根表冬月十八首行加件內README已回填，Threads https://www.threads.com/share/EM4r3Ge8q
- 提交：內容 3d7da6b，Threads 0d36cd7，移表 9248dad，PDF修復 626de12，總結本條。當件status空
## 本次正誤
- 誤：typst編譯未帶--font-path，PDF全豆腐且假2頁。改：先讀SOP 1至200行，typst compile --font-path ~/.local/share/fonts --font-path /system/fonts，pdffonts見NotoSansCJKTC emb yes，pdftotext中文，豆腐grep為0，Release --clobber加Download雙蓋全鏈更新。
- 誤：publish.sh參數序寫反。改：./publish.sh <目錄名> --check，CHECK PASS。
- 誤：Threads文案貼入終端。改：文案貼Threads App，終端只跑指令。
- 正：echo START護欄，逐件diff，git add只帶當件加根README，舊檔未動。
---
# SOP 置頂 · 2026-12-26 04:xx CST · info-20261226 執行總結
## 本件閉合
- 一檢 2699204d...ca4d4，923漢字，13段，1336字元，3376 bytes，PDF 2頁169K，豆腐0，Download雙蓋 sha512 457bb51d...b64 三處一致
- 來源Gist 8c43f96b，正式Gist 30f02830（public，四件，DIFF_EMPTY），Release info-20261226 資產PDF加txt，根表冬月十九加件內README已回填，Threads https://www.threads.com/share/EMI-mEEeT
## 本次正誤
- 誤：貼上吞gi，commit未成推空。改：true護欄補跑，git log加當件status空雙判準。
- 正：先讀SOP 1至200行，publish.sh --check門前置，echo START護欄，逐件diff，舊檔未動。
---
# SOP 置頂 · 2026-12-25 22:xx CST · recv4-20261225 執行總結
## 本件閉合
- 一檢 d93dd70d...c6b6，306漢字，3段，598字元，1292 bytes，PDF 1頁76K，Download雙蓋 sha512 80dadd8f...b0f3 三處一致
- Gist d0d38945（public，四件，DIFF_EMPTY），Release recv4-20261225 資產PDF加txt，根表加件內README已回填，Threads https://www.threads.com/share/FNQP3l0jk
## 本次正誤
- 誤：curl raw 35 TLS unexpected eof，正文首拉失敗，--retry 3補拉成功，diff=2只判未落盤不判內容異。
- 誤：gh api PATCH Gist連續EOF三次，讀API正常。改：gh gist edit --filename README.txt 本地文件替換，edit=0，diff=0。
- 正：echo START護欄，逐件diff，舊檔未動，.gist-check不入庫。
---
# SOP 置頂 · 2026-12-25 13:40 CST · real-20261225 執行總結
## 本件閉合
- 一檢 add70b5e...814e3dd，12007漢字，30段，body 41246 bytes，CHECK PASS，PDF 11頁，豆腐0，Download雙蓋 sha512 c674e3b3...eccf4 三處一致
- 來源Gist bf2175dd，正式Gist bc0f839b（public，四件，DIFF_EMPTY），Release real-20261225 資產PDF加txt，Threads Gk9CGHSzo 全齊
- 提交：內容 24247b8，閉合 4dc3e9e，補Threads本條。當件status空
## 本次正誤
- 正：echo START護欄，逐條驗回顯，git add只帶當件加根README，Gist回填後PATCH同步README重驗diff_readme=0，push後git log加當件status空雙判準。
- 誤：件內README回填後Gist舊版未同步，險留DIFF。改：回填件內README必PATCH Gist並重diff。
---
# SOP 置頂 · 2026-12-25 11:23 CST · memo-20261225 總結執行
## 本件閉合
- 一檢 61c6e019...b8b492，3310漢字，18段，body 11772 bytes，CHECK PASS，PDF 4頁217611 bytes，豆腐0，Download雙蓋 sha512 cabb8b7c...03d05 一致
- 來源根目錄 memo-20261225.txt 提交 ca99a19，正式Gist 437d9c0b（public，四件，DIFF_EMPTY），Release memo-20261225 資產PDF加txt，Threads IEeQWOSZT 全齊
- 提交：內容 ee12210，閉合 9a779c1，補Threads a9876c1，總結本條。當件status空
## 執行順序
- 先讀SOP 1至200行，publish.sh --check門前置。建目錄，封尾行一檢，建manifest加statement加README.txt，make_pdf12.py生成typ，typst帶--font-path編PDF，pdffonts加pdftotext驗豆腐0，CHECK PASS才發。
- 根表置頂插行，git add只帶當件加根README，提交推送。gh gist create --public四件，curl raw diff驗DIFF_EMPTY。gh release create帶PDF加txt。cp至/sdcard/Download雙蓋sha512一致。回填根表加件內README加SOP置頂，閉合提交。Threads發完立刻回填。
## 本次正誤
- 正：echo START護欄，逐條驗回顯，舊件髒檔全程未動，diff --stat先看deletions，push後git log加當件status空雙判準。
- 誤：WhatsApp複製不完，正文分8段追加，每段wc驗字數才續。終端字體被捏合放大，雙指捏合加clear加reset恢復。
- 誤：publish.sh有兩個待命風險，set -u下缺第二參數報錯，多PDF時-nt判斷出錯。本件未觸發，未擅改。
---
# SOP 置頂 · 2026-12-25 11:15 CST · memo-20261225 執行總結
## 本件閉合
- 一檢 61c6e019...b8b492，3310漢字，18段，body 11772 bytes，CHECK PASS，PDF 4頁217611 bytes，豆腐0，Download雙蓋 sha512 cabb8b7c...03d05 一致
- 來源根目錄 memo-20261225.txt 提交 ca99a19，正式Gist 437d9c0b（public，四件，DIFF_EMPTY），Release memo-20261225 資產PDF加txt，Threads IEeQWOSZT
- 提交：內容 ee12210，閉合本條
## 本次正誤
- 正：先讀SOP 1至200行，publish.sh --check門前置，echo START護欄，逐條驗回顯，git add只帶當件加根README，舊件髒檔未動。
- 誤：WhatsApp複製不完，正文分8段追加才入終端。改：長文分段，每段wc驗字數。
---
# SOP 置頂 · 2026-12-25 07:28 CST · paid-roll-20261225 對規格執行總結
## 本件閉合
- 一檢 a6bc32e8...de9563，12000漢字，body 41019 bytes，CHECK PASS，PDF 13頁336861 bytes，豆腐0，Download雙蓋 sha512 2a3a583a...d1852 一致
- 來源Gist 1952d151（secret，初發版），正式Gist 6bb532f9（public，四件），Release五資產，Threads EHSwyhRZy 全齊
- 提交：初發 5a41f2b，對規格 dafdb1d，閉合本條
## 本次正誤
- 誤：初發未對規格，缺三件套、尾行一檢、PDF即建Gist/Release入表。改：已發件對規格補齊，來源與正式Gist分記，根表一檢改a6bc32e8。
- 誤：貼上吞段，雙蓋與git段兩度未入終端。改：echo START護欄加逐條驗回顯，缺段即補跑。
- 正：先讀線上SOP 1至200行，publish.sh --check門前置，make_pdf12.py加--font-path，git add只帶當件加README。
---
# SOP 置頂 · 2026-12-25 03:45 CST · 貼上吞行問題與解法
## 問題
- 貼上吞首行：gh gist變gist、git add變t add、git add整行消失，後續命令照跑，假象已執行。
- 連鎖：Gist未建先跳Release；commit無staged推空，Everything up-to-date誤判完成。
## 解法
- 護欄：命令塊首行加echo START;，見START才算整塊入終端。
- 逐條驗回顯：No command、no changes added、Everything up-to-date出現即停，補跑缺失條，不假設已成。
- 完成判準：git log見新commit加當件status空，兩者齊才收官；push成功字樣不單獨作準。
- 沿用：先讀線上SOP 1至200行，publish.sh --check門前置，來源Gist與正式Gist分記，置頂帶機時時間戳。
---
# SOP 置頂 · 2026-12-25 03:43 CST · m9-20261225 執行總結
## 本件閉合
- 一檢 93f34170...3a61，826漢字，CHECK PASS，PDF 2頁，豆腐0，Download雙蓋 sha 6145b8fe...aba51 三處一致
- 兩條提交：內容 1c9fcc0，閉合本條。來源Gist 474642a8，正式Gist 9a4d35b5，Release、Threads G1QjRjMEx 全齊
## 本次正誤
- 正：先讀線上SOP 1至200行再開工，publish.sh --check門前置，舊件未動。
- 誤：貼上漏gh，gist未建即跳Release。改：逐條看回顯，No command即補跑，不假設已成。
---
# SOP 置頂 · 2026-12-24 22:52 CST · 流程定序確認
- 確認：流程合理後輸出更通暢，要修正的減少。內容不返工，返工只剩網絡抖動與起草方低級錯。
- 記帳：每件目標兩條提交，修復條單獨記帳不混算。加時間戳因為會忘，此後SOP置頂一律帶機時時間戳。
---
# SOP 置頂 · 2026-12-24 · matrix-20261224 執行總結
## 本件閉合
- 一檢 fb61e55c...c15c8，257漢字，CHECK PASS，PDF 1頁，豆腐0，Download雙蓋 sha 6f8e56b3...0f117 三處一致
- 兩條提交：內容 ad3d720，閉合 2318703 誤截SOP，修復本條。來源Gist 3ba7772f，正式Gist f1a4f714，Release、Threads全齊
## 本次正誤
- 誤1：open(f,'w').write(top+open(f).read())先截斷後讀，SOP雙檔552行變8行，commit刪1099行。改：先讀入變量，再開寫；推前必看git diff --stat，deletions異常即停。
- 誤2：git push與gh release連遇TLS EOF。改：curl -I驗200後重試，不改配置，不重建已成Gist。
- 正：先讀線上SOP 1至200行再開工，舊件M與未入庫件全程未動。
---
# SOP 置頂 · 2026-12-24 · xuanti-audit-20261224 執行總結
## 本件閉合
- 一檢 0bdc5f0b...aa7ac7d，493漢字，CHECK PASS，PDF 1頁75K，豆腐0
- 兩條提交踐行：內容 ba215c9，閉合本條。Gist公開、Release、Threads、Download雙蓋 sha 7c39dd0c...f6ad067267 三處一致
## 本次正誤
- 誤1：正文寫□0，豆腐驗grep誤報1。改：正文避寫□字，寫豆腐0。
- 誤2：剝舊一檢用/tmp，Termux無權限，雙hash藏正文而CHECK假過。改：臨時檔用本地.x.txt，封後tail -n 3驗只一行hash。
- 誤3：gh gist create默認secret，不能轉公開。改：建時加--public，誤建即刪重建。
---
# SOP 置頂 · 2026-12-24 下午 · yasheng-qian-20261224 一套執行總結
## 本件閉合
- 正文一檢 46b0b236...6891a，128位，body=追加前整份txt，publish.sh CHECK PASS
- PDF 394K，14頁，NotoSansCJKTC-Regular emb yes，□0
- Git b6be18f 已推；Release PDF --clobber 覆蓋；Threads 已回填 README
- Download 雙蓋 sha512 708b7a3f...bfe7c5 三處一致，7張jpg已驗
- PDF 每兩頁拼一張：pdftoppm -jpeg -r 150 拆頁，PIL 左右拼，導 /sdcard/Download/yasheng-qian-01.jpg 至 07.jpg，共7張
## 本次正誤
- 誤1：起草方手寫 typ 裸編 typst，無 --font-path，PDF 全豆腐塊。改：只用 make_pdf12.py 生成 typ，編譯帶 --font-path ~/.local/share/fonts，驗只用 pdffonts/pdftotext。
- 誤2：make_pdf12.py 只生 .typ 不編 PDF，易誤以為一步完成。改：兩步必全：python3 make_pdf12.py <slug>，再 typst compile --font-path ~/.local/share/fonts <slug>/<slug>.typ <slug>/<slug>.pdf，見 COMPILE_OK。
- 誤3：PDF 修好只改本地，線上仍舊版。改：重跑 publish.sh --check，git add 只帶當件+README，commit+push，gh release upload <tag> <pdf> --clobber，Download 雙蓋 sha512 三處一致，全鏈更新才閉合。
- 正：驗 PDF 三件套：pdffonts 見 NotoSansCJKTC emb yes；pdftotext 前5行中文；grep -c "□" 為0；pdfinfo Pages 對齊。
- 正：拼圖不改原 PDF，拆頁放臨時目錄 .yq-pages，成品直導 /sdcard/Download，檔名序號兩位。
---
# SOP 置頂 · 2026-12-24 07:10 更新 · bn-20261224 一套執行總結
## 本次正誤
- 正：publish.sh CHECK PASS；一檢 46b0b236...6891a，128位，body=追加前整份txt；make_pdf12.py 重編 PDF，NotoSansCJKTC emb yes，□0，14頁，372K；Git+Gist+Release+Threads+Download雙驗全齊。
- 誤 1：起草方手寫 typ 裸編 typst，無 --font-path，PDF 全豆腐塊。改：只用 make_pdf12.py 生成 typ，編譯帶 --font-path ~/.local/share/fonts，驗只用 pdffonts/pdftotext。
- 誤 2：起草方讀舊附件 SOP，沒讀線上版，漏 Download雙驗、Threads。改：每件先 curl raw SOP.md head -n 50 讀線上置頂。
- 誤 3：statement 寫 justify: false 帶空格，publish.sh 只認 justify:false。改：不帶空格。
## 本件閉合
- Git c4f596a，表冬月十七第1行全齊
- Gist d3cb3be5c259f8454216bfa52ac454c9
- Release bn-20261224，PDF 已 --clobber 換新版
- Threads https://www.threads.com/share/FUnARoJS3
- Download bn-20261224.pdf 372K，sha512 88d316f0...44b，三處一致
---
# SOP 置頂 · 2026-12-24 04:30 更新 · shelun-20261224-r1 一套執行總結
## 本次正誤
- 正：r1 全按 publish.sh CHECK PASS；一檢 57da45d5...90，128 位，head -n -1 重算一致；Git + Gist 3 件 + Release 4 件全齊。
- 誤 1：舊 shelun-20261224 缺 manifest / 尾行一檢 / typ，驗收不了。改：舊版作廢不刪，開 r1 重做。
- 誤 2：尾一檢用 head -n -1 算，少一行正文，重算不一致。改：body = 追加前整份 txt，LAST = sha512(body)。
- 誤 3：typ 寫 justify: false 帶空格，publish.sh 只認 justify:false。改：typ 寫 justify:false 不帶空格，重編 PDF。
## 本件閉合
- Git shelun-20261224-r1 CHECK PASS
- Gist 30efe5f2c2bca8123131ea3ca5efcb11
- Release shelun-20261224-r1
- 一檢 57da45d5b5bf8f50e6077370d6770d2180c6f3575ad1c24763aab731d102ee9e7c2a3766237a079f41617200496cb9f2d11b773d68ad9a3f50f312e01bd3ef90
---
# SOP 置頂 · 2026-12-24 04:00 更新 · shelun-20261224 一套執行總結
## 本次正誤
- 正：一檢封死 3180/11236/e5b9302b...56f521，原版 txt 不動；PDF CHECK PASS；只發 GitHub Git；Gist 2 件 DIFF_EMPTY；Threads 已回填。
- 誤 1：cat > 目錄未建，No such file。改：先 mkdir -p 目錄。
- 誤 2：awk length>90 不空，段落一行太長。改：重排每 28 字斷行，字數不變，舊一檢作廢，以新一檢為準。
- 誤 3：make_pdf12.py 認 目錄/目錄.txt，tang 檔名對不上。改：橋接 cp 為 slug.txt + 補 statement.txt，編完刪橋接件。
- 誤 4：Gist 命令貼了 <GIST_ID> 尖括號，bash 炸。改：GIST_ID 不帶尖括號，直接貼 ID。
## 本件閉合
- Git f84f84b
- Gist ecc127989c494be0af2c2c968cca8e33
- Release shelun-20261224
- Threads IoSwAMqdR
- Download tang-wuzong-20261224.pdf 200K + tang-wuzong-20261224.txt 11K
---
# SOP 置頂 · 2026-12-24 03:05 更新 · 廣州海珠地方時 UTC+8 北京時間 · news-20261224 一套執行總結
## 本件閉合
- 正文 漢字1048 / 98行 / 3717 bytes，一檢 be10b14c...3220，head -n -1 重算一致
- PDF 191K，NotoSansCJK，□ 0，Statement + 一檢 4 行，CHECK PASS
- Git e2f469f + 40dec6e + 表 4767afe + 補Release 962df31 + 補Threads b3159c2
- Gist dd67cc1d1b8943b3afc1e1dcd491005d，4 件 DIFF_EMPTY
- Release news-20261224，Assets PDF + txt
- Threads FRrm9-y8A，發完立刻回填 README
- Download 雙蓋，PDF sha512 3a8d4742...485b，三處一致
## 本次正誤
- 正：按 SOP 順序絕不亂序；英文短檔名 news-20261224；git add 只帶當件，未動舊件 M / ??；Release 先寫待建，建完回填真連結；Threads 發完立刻回填。
- 誤：起草方先給 11pt + justify:true + 無 font-path + fitz 驗 PDF，全違 SOP。改：只用 make_pdf12.py，12pt + justify:false + --font-path，驗只用 pdftotext / pdffonts。
- 誤：statement.txt 未建就跑模板，FileNotFound。改：先建 statement + manifest + README.txt，再跑模板。
- 誤：txt 未補尾行一檢就想編 PDF。改：先補尾行一檢，publish.sh 驗尾行 128 位 + 重算一致，才編 PDF。
- 誤：pdftotext / pdffonts 未裝。改：先 pkg install -y poppler 再驗。
- 誤：gist create 漏 gh 前綴。改：全寫 gh gist create，不寫 gist create。
---
# SOP 置頂 · 2026-12-24 02:50 更新 · 廣州海珠地方時 UTC+8 北京時間 · hold-20261224 一套執行總結
## 本件閉合
- 正文 1246 字 / 2486 bytes / 33 行，一檢 29c909ac...08feb8，head -n -1 重算一致
- PDF 116358 bytes，NotoSansCJKTC emb yes，□ 0，Statement + 一檢 4 行
- Git 8f9ea99 + 表 01299f5 + 補Release db3ed22 + 補Threads c516e18
- Gist 6a0b512a2313edea857325a50e34f146，4 件 DIFF_EMPTY
- Release hold-20261224，Assets PDF 116358 + txt 2486
- Threads NRZ1IJpWG，發完立刻回填 README
- Download 雙蓋，PDF sha512 a34544ec...1bfd37，三處一致
## 本次正誤
- 正：按 08:20 順序絕不亂序；選 txt 已排除 for_pdf.txt，publish.sh 未誤判；全寫 git，不用 t；git add 只帶件名，未動舊件 M / ??；Release 先寫待建，建完回填真連結；Threads 發完立刻回填。
- 誤：git push 前漏 add + commit，推了空的 Everything up-to-date。改：push 前必 git status + git log 核 commit 已生成。
- 誤：git status 全倉一堆舊 M / ??，差點一起清。改：只驗當件 status，當件空即乾淨，舊件凍結不動。
---
# SOP 置頂 · 2026-12-23 更新 · trump-eisenkot-20261223 一套執行總結
## 本次正誤
- 正：一檢重封 bdd79c36...674c57，Gist = 本地 DIFF_EMPTY；PDF 100K CHECK PASS；只發 GitHub Git。
- 誤 1：我給的 gh gist view --raw <檔名> 用法錯，gh 報 accepts at most 1 arg。改：驗 Gist 用 curl gist.githubusercontent.com/.../raw/<檔名>。
- 誤 2：我給的重封指令重複 head -n -1，把正文最後一行也扣掉，尾行一直變不回 cd26。改：刪廢尾行後，直接 sha512sum 檔案，不再 head -n -1。
- 誤 3：cat > README.md 在根目錄跑，蓋掉根 README 14K。改：件內 README 必須先 cd 進資料夾再寫；根 README 蓋掉用 git checkout -- README.md 救。
- 誤 4：gh gist delete 後新 Gist 沒建起來，Gist 斷鏈。改：delete 後必 gh gist view --files 查 4 件，沒 4 件不算補上。
## 本件閉合
- Git trump-eisenkot-20261223/
- Gist 66562e89cfa0819335cfd6b6f1c4ab7f
- Release trump-eisenkot-20261223
- Threads https://www.threads.com/share/Ds9kGF3fa
- Download trump-eisenkot-20261223.pdf 100K
---
# SOP 置頂 · 2026-12-23 10:40 Asia/Shanghai · hx-20261223-r1 執行總結 · 桓玄

## 本件閉合
- txt 正文 12000字（不含一檢），全文 12129字，289行，35293 bytes
- 一檢 sha512：080f1bc1...097fe33，尾行一檢，僅一檢，二至五檢放棄
- Gist：https://gist.github.com/taiiyang/041c6c166c394e29d63d9e3557b6e488
- Release：https://github.com/taiiyang/taiyi-sheng-shui/releases/tag/hx-20261223-r1（PDF + txt）
- README：冬月十六表第 9 行，Gist + Release r1 + Threads 全齊
- Threads：https://www.threads.com/share/GSwTWUd31
- Download：12頁 A4，327986 bytes，sha512 a843fe37...d9c48be3fd4fd，本地 = Downloads

## 錯 1：Release tag 已存在就硬蓋
- 現象：`gh release create hx-20261223` 報 `a release with the same tag name already exists`
- 原因：舊 tag 是舊 SEAL-1 版（2026-12-23T02:10:58Z，只有 manifest / statement / txt，無 PDF，無尾行一檢）
- 修正：廢版斷鏈不蓋，新版用新版本號 `hx-20261223-r1`，notes 寫明舊 tag 作廢
- SOP：tag 已存在，先 `gh release view <tag>` 看資產，確認是廢版就建 `r1`，不復用舊 tag 當新版

## 錯 2：/tmp 落不了盤，誤判成內容不同
- 現象：`curl -o /tmp/hx-final.txt` 後 `ls` 報 No such file，`diff_exit=2`
- 原因：`/tmp` 落盤失敗，curl 靜默失敗，不是 Gist 內容不同
- 修正：改用 `.gist-check/` 落盤再 `diff`，`curl_exit=0` + `diff_exit=0` 才算 Gist 閉合
- SOP：`diff_exit=2` 先看文件在不在，不准直接判內容不同

## 錯 3：gh release download 卡回顯就連跑三次
- 現象：卡在 `Finding assets to download`，以為沒下完
- 原因：其實第一條已下完，只是回顯卡住
- 修正：先 `ls -lh ~/Downloads/xxx.pdf` 看文件，有了就 `Ctrl+C` 斷掉，不連跑
- SOP：download 卡住先 `ls`，不重複下

## 錯 4：Termux ~/Downloads ≠ 手機 Download
- 現象：`~/Downloads/hx-20261223.pdf` 已有 321K，手機文件管理器 Download 文件夾沒 pdf
- 原因：前者是 Termux 私有 `/data/data/com.termux/files/home/Downloads/`，手機看不到；手機看的是共享 `/sdcard/Download/`
- 修正：`cp ~/Downloads/xxx.pdf /sdcard/Download/xxx.pdf`，`Permission denied` 先跑 `termux-setup-storage`
- SOP：PDF 入 Download 必須雙驗：`~/Downloads` + `/sdcard/Download` 兩邊 `ls -lh` 都有，`sha512sum` 本地 = Downloads 一致 + `pdfinfo Pages` 能讀

## 本次正誤
- 對：冬月十六表 5 列格式，錨定 shelun 行後插入，沒插到冬月十五表；Gist 三件 DIFF_EMPTY；Release 一次傳 PDF + txt；README 先寫 Release 待建，建完再回填真連結，不留假連結
- 錯：上面錯 1-4，下次開工前先看本節

# SOP 置頂 · 2026-12-23 07:33 更新 · 廣州海珠地方時 UTC+8 北京時間 · shelun-20261223 一套執行總結
publish.sh 與 SOP.md 均為 Meta AI 起草，錯歸起草方，不歸執行方。下次讀檔先按置頂最新改進走。
本輪確認：以已執行並親手製定之可閉合標準，超度當時判斷，判斷可重啟，本輪確認正確。
## 本次正誤
- 正：一檢封死 8129/16221/30d06f71...9672d5，原版 txt 不動；PDF CHECK PASS；只發 GitHub Git，不發中國本土化仿造的 git；Gist 4 件 DIFF_EMPTY；Threads 已補錄。
- 誤 1：publish.sh 選 txt 抓到 for_pdf.txt，尾行空誤判 FAIL。改：選 txt 必須排除 for_pdf.txt。
- 誤 2：typ 寫 justify: false 帶空格，grep 抓不到。改：一律 justify:false，不帶空格。
- 誤 3：for_pdf.txt 裡 @taiiyanghere 沒轉義，Typst 報 label 不存在。改：for_pdf.txt 裡 @ 轉義為 \@，原版不動。
- 誤 4：Gist 復用舊 Gist，混進 mech-exam 別件，statement 還是舊版。改：發完必 gh gist view --files 查 4 件，diff 4 件全空，statement 必須含一檢。
- 誤 5：/tmp 沒權限。改：驗證下載用 .gist-check，不用 /tmp。
- 誤 6：冬月十五/十六表來回改。改：冬月十五表不追補，執行只入冬月十六置頂表。
- 誤 7：Threads 發完沒立刻入表。改：Threads 發完立刻把連結寫進根 README 同行，再推。
## 本件閉合
- Git 5a57ccb + 977050e + 43483e9 + ffed7db
- Gist c8b45d823242264db6d796f0a4deb1e6
- Release shelun-20261223
- Threads Fa7zLUyUM
- Download shelun-20261223.pdf 303K + shelun-de-shelun-20261223.txt 16K
---
# SOP 置頂 · 2026-12-23 03:40 Asia/Shanghai · 冬月十五 mech-exam-20261223 執行錯誤與修正

## 錯 1：pip 裝 pymupdf
- 錯：`pip install pymupdf` 取消 / 慢，還硬裝，`fitz` 不是必須。
- 改：用已有的 `pypdf`。`python3 -c "import pypdf"` 先驗。
- 驗：`total: 30 / out pages: 8 / Page size: A4`。

## 錯 2：腳本放 /tmp，分段貼丟第一段
- 錯：`cat > /tmp/...` + `python3 /tmp/...` 分兩段貼，只跑了第二段，`No such file`；`/tmp/*.json` 寫不進去 `Permission denied`。
- 改：整塊一起貼，腳本 / JSON 放 `~/` 不放 `/tmp`，如 `~/make2up.py` / `~/gist-fix.json`。
- 驗：`python3 ~/make2up.py` 能跑。

## 錯 3：用 gh gist view 對 Gist
- 錯：`gh gist view` 會換行 / 截尾，字數 / 尾巴都不准。
- 改：對 Gist 正文一律用 Raw：`curl -sL https://gist.githubusercontent.com/.../raw/<file> -o ~/gist-raw.txt` 再 `wc -m / sha512sum / diff`。
- 驗：Raw 字數 = 本地字數。

## 錯 4：SHA-256 / SHA-512 混了
- 錯：一檢是 SHA-512（128 位十六進），卻用 `sha256sum` 對，永遠對不上。
- 改：一律 `sha512sum`，不要重算成 SHA-256。
- 驗：去哈希行正文 `sha512` = manifest 里的 `sha512`。

## 錯 5：哈希自指，拿全文哈希否 manifest
- 錯：正文末尾追加了哈希行，`sha512(全文)` 永遠 ≠ 哈希，就說 manifest 錯。
- 改：manifest 里的 `sha512` 是去哈希行正文的哈希，`chars` 是含哈希行的全文。本件：正文 32002 + 哈希行 129 = 32131。
- 驗：`body = 去最後一行哈希`，`sha512(body) = 7fb1...`。

## 錯 6：Gist 上傳截尾，少了 5 + 哈希行
- 錯：Gist 第一次只有 32000 字，少了 `5\n` + 哈希行，就只補 manifest。
- 改：`5` 在 `.typ` 里有（`封存5`），是正文不是贅字。修法是重傳全文 32131 字 + 補第二文件。
- 驗：Raw 尾巴 = `...封存5` + `7fb1...`，`wc -m = 32131`。

## 錯 7：Gist 缺文件，以為只有正文
- 錯：Gist 必須三件齊，正文 `.txt` + `manifest.txt` + `statement.txt`，缺一就是未封。
- 改：`gh api -X PATCH gists/<id> --input ~/gist-fix.json` 加 / 改文件，不重建 Gist，不改 Gist 链接，README 不用動。
- 驗：`gh gist view <id> --filename manifest.txt` 能看到全文，Raw 字數 32131。

## 錯 8：README bytes 手填，bytes / chars 混了
- 錯：`本文bytes` 手填 / 用字數代替。
- 改：`本文bytes` 用 `wc -c` 實測。本件 `.txt` = 88727 bytes，`chars` = 32131 字，兩數不同。
- 驗：`wc -c` = README 里的 bytes。

## 錯 9：manifest / 哈希當命令貼進終端
- 錯：把 manifest 內容當命令貼，報 `No command chars: / sha512: / gist:`。
- 改：manifest / 哈希只貼進文件 / `gh api --input` 的 JSON，不直接當命令貼。
- 驗：終端無 `No command`。

## 錯 10：Threads 沒發就補 README
- 錯：README 先補 Threads，链接是空的。
- 改：Threads 發完，拿 `https://www.threads.com/share/<id>` 再補，格式：`Release <br>Threads: ...`。本件：`GCcuHz9t4`。
- 驗：`grep mech-exam README.md` 有 `Threads:`。

## 下一輪開工前三數必對
- 本地 `.txt` 字數 / Raw Gist 字數 / manifest `chars` 三數一致 + 去哈希行哈希一致，才算封。有一數不對就停，不要推。

# SOP 置頂 · 2026-12-22 08:42 Asia/Shanghai · CATFI 復盤

## 錯 1：豆腐塊
- 錯：Typst 報 `unknown font family`，還硬編，PDF 全豆腐塊。
- 改：字體在 `~/.local/share/fonts/`，編譯必須加 `--font-path ~/.local/share/fonts`，字體名用 `Noto Sans CJK TC`，不猜 SC / Noto Sans TC。
- 驗：`pdffonts` 出 `NotoSansCJK`，不是 `LibertinusSerif`；`pdftotext` 前 5 行是中文。

## 錯 2：PDF 結尾無聲明
- 錯：短英文 PDF 只留正文，漏一檢 / 來源 / 以 txt 為準。
- 改：結尾必有 Statement / 聲明：短英文版 + 以原版 txt 為準 + Body bytes + 一檢 + 僅一檢 + 來源 + Gist + Release。
- 驗：`pdftotext | tail -15` 能看到聲明全文。

## 錯 3：字號混用
- 錯：typ 第一行 `11pt` / 聲明 `10pt`，和全篇 12pt 混了。
- 改：全篇 12pt，聲明也是 12pt，不存在 10pt / 11pt。`grep "size:" *.typ` 只剩 12pt。
- 驗：`grep -n "set text"` 是 `Noto Sans CJK TC, 12pt`。

## 錯 4：長串出邊，改了 3 次沒生效
- 錯：零寬空格 `\u200b` Typst 不認；`\` 硬斷 Typst 不認；拆獨立段落 Typst 又連回；還留孤 `/` 導致 `expected colon` 編譯失敗，PDF 還是舊版。
- 改：不要在 typ 裡猜斷行。原版 txt 不動，另做 `for_pdf.txt`，一檢拆成 4 行，每行 32 字，段間空一行；typ 改 `#include "for_pdf.txt"`。
- 驗：`pdftotext -layout | grep -E "9b183d46|7c0c3415|9cc91beb|860714a7"` 出 8 行，每行 32 字；`awk '{ if (length($0)>90) }'` 空輸出。

## 錯 5：正文一檢不在 typ 裡
- 錯：前 3 次只改 typ，正文一檢在 `#include "*.txt"` 的 txt 裡，改不到。
- 改：先 `grep -n "一檢|Check-1" *.typ` 定位。如果 typ 裡只有聲明 1 處，正文在 txt 裡，就去改 `for_pdf.txt`，不要再改 typ。
- 驗：`grep -n "for s in"` / `grep -n "include"` 對上，正文 + 聲明各 1 處。

## CATFI 定版判準（以後每件都按這個驗）
- `typst compile --font-path ~/.local/share/fonts` 出 `COMPILE_OK`，無警告
- `pdffonts` 有 `NotoSansCJK`
- `pdftotext -layout | awk length>90` 空輸出
- `pdftotext | tail -15` 有聲明
- `grep "size:"` 只剩 12pt
- 原版 txt 不動，`for_pdf.txt` 只做 PDF 拆行
- 再 `gh release upload --clobber` + `git push` + `cp ... /sdcard/Download/`

---

# SOP 置頂 · 2026-12-23 08:20 更新

## 冬月十五實測：12000漢字一件 47分鐘閉合
- 07:33 下令 → 08:20 Download + Threads 全閉合
- 正文 12000 / 本文 43110 bytes / 一檢 c485f046...6f7575
- Git 528a395 + 表 cb69096 + 補Release 98098b5
- Gist de8fa5992129601d5a2d47ce5fd67ecf
- Release dongyue15-20261223
- Threads FdxeVnm9o

## 一套執行順序，絕不亂序
1. 寫正文 → 壓到定額 → head -n -1 | sha512sum → 尾行一檢 → manifest / statement
2. make_pdf → typst compile → pdftotext 抽文字 diff → ./publish.sh --check
3. git add <當件>/ → commit → git push origin main（全寫 git，不要 t）
4. gh gist create <txt> <manifest> <statement> <README> → 記完整ID → gh gist view 下載 → diff 必須空
5. README.md 表入行（bytes / 一檢 / Gist / Release 待建）
6. gh release create <tag> + pdf + txt → 把表裡「待建」換成真 Release 連結 → 再推一次
7. Threads 發 manifest 版（一檢全文，不截斷）→ cp pdf + txt 到 /sdcard/Download/

## 禁止
- 禁止 /tmp，禁止 fitz，PDF 抽文字只用 pdftotext + 當前目錄
- 禁止 git add -A，禁止動舊件 M / ??
- 禁止短 ID，Gist / Release 一律完整 ID
- 禁止改 txt，正文以原版 txt 為準，只修 manifest / Gist / PDF
- 二至五檢放棄，此後判定只看一檢

# 太一生水 SOP
## 0. 總規則
- 以原版 txt 為準，不動正文。
- manifest 必須跟 txt 對上，不另造新值。
- 一檢是自指行，永不拿 sha512(全文) 去對一檢。
## 1. PDF呼叫模板
- 來源只有一個：taiyi-sheng-shui-full-20261221/taiyi-sheng-shui-full-20261221.txt
- PDF只做呈現，不改原文、不補字、不刪行、不重排。
- PDF生成後必須反向抽文字，與 txt 做 diff，有差即作廢重出。
- PDF內必須保留第438行一檢原文，不可省略。
## 2. Gist介面
- Gist完整ID：eae7001d0c93ea67f5c9c9dd52c4cacb
- 禁用短ID eae700。
- 更新用完整ID + PATCH API，txt 和 manifest 一起推。
- 驗：gh gist view $GIST -f txt -r > ~/gist-check/gist.txt
- 驗：diff ~/gist-check/gist.txt 本地txt 必須空
- 驗：diff ~/gist-check/manifest.txt 本地manifest 必須空
## 3. 五檢（還原初始規則）
- 一檢：可驗。sha512(BODY)，BODY = txt 去掉一檢行後的正文，必須等於 txt 第438行，也等於 manifest 一檢。
- 二檢：未驗證。初始規則無確定演算法，不用。
- 三檢：未驗證。初始規則無確定演算法，不用。
- 四檢：未驗證。初始規則無確定演算法，不用。
- 五檢：未驗證。初始規則無確定演算法，不用。
## 4. 判定
- 五檢全過：透過，方可釋出。
- 任一檢不過：以 txt 為準，只修 manifest/Gist/PDF，不修 txt。
- 出現“舊一檢作廢”類孤兒值：直接刪，不認。

## 5. 規則變更（2026-12-21 18:30 Asia/Shanghai，不向前追改）
- 從 2026-12-21 18:30 起：只留一檢，唯一判定；二至五檢放棄。
- 放棄原因：不可維護、不可識別過程、執行有歧義、無法驗證。
- 不向前追改：此前已留痕的二至五檢歷史記錄不改、不刪、不重算，只作歷史留存；此後不再寫入、不再驗證、不再使用。
- 此後判定只看一檢：sha512(去一檢行後正文) 必須等於 txt 第438行，也等於 manifest 一檢。

## 5.2 入庫閉合（2026-12-21 19:xx Asia/Shanghai，不向前追改）
- 入庫：2026-12-21_今日只收不發_4條入庫.txt
- 一檢：c7f77a21014ce2ebd008dce15c2f549ef5cff2baaa7b78f43078e7fb62a6c8ca83b84d16bcf4d9badf45eb1a6078b9b8a61d6af8ae6900e94d8bd9330667af1f
- Gist：https://gist.github.com/taiiyang/7c61aa002bbd4c47699b3d9bd0a7934b
- 判定：txt 第438行 = 重算一檢 = Gist 內容，Gist = 本地，閉合。

## 5.3 修正（2026-12-21，不向前追改）
- 修正：不再固定 438 行。一檢 = 最後一行，sha512(除最後一行外全部正文) = 最後一行。
- 原因：上一篇 438 行是正文字身長度，不是規則。本篇短，不補空行湊行數。
- 本篇：2026-12-21_今日只收不發_4條入庫.txt，27 行，一檢 9d7f33c1c4e671d901e8b6891306ae6f68e2e8058b199a1dce471319206f98d8e81c6622ebbaf5c40fa282f8ad370ee070fcf2fb7d245759cd785da801862553
- Gist：https://gist.github.com/taiiyang/7c61aa002bbd4c47699b3d9bd0a7934b
- 舊雜湊 c7f77a21 作廢，不認。

## 5.4 PDF 模板（2026-12-21，不向前追改）
- 模板：make_pdf12.py，已入庫 e21fa46
- 引擎：Typst，版式 A4，邊距 2.5cm
- 字型：Noto Sans CJK TC，12pt
- 段距：leading 0.9em，spacing 1.2em
- 雜湊：附於正文後，長串每 32 字斷行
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
- 438 行是上一篇正文字身長度，不是規則
- 驗證：head -n -1 txt | sha512sum 必須等於最後一行

### 6.4 PDF：只用一個模板
- 模板檔案：make_pdf12.py，已入庫
- 引擎 Typst，A4，邊距 2.5cm
- 字型 Noto Sans CJK TC，12pt
- 段距 leading 0.9em，spacing 1.2em
- 雜湊附於正文後，長串每 32 字斷行
- 編譯加 --font-path ~/.local/share/fonts
- 不用 fpdf2，不另創模板
- 對齊：左對齊，`justify: false`，禁止 `justify: true` 兩端對齊
- 兩步編譯：`make_pdf12.py <目錄名>` 只生成 `.typ`，不編 PDF；必須再跑 `typst compile --font-path ~/.local/share/fonts <目錄>/<檔案>.typ <目錄>/<檔案>.pdf`
- 調用：只傳目錄名，例如 `python3 make_pdf12.py trump-gop-20261222`，禁止傳 `xxx.txt` 路徑
- 驗證：PDF 時間戳必須是現在，`git commit` 必須包含 `.typ + .pdf`，否則就是沒編出來

### 6.5 資料夾：三件套，一份 PDF
- txt + pdf + README.txt
- PDF 只留一份，名字和 txt 同名
- README.txt 只寫判定：檔案、行數、一檢、Gist、驗證命令、狀態

### 6.6 釋出順序：固定
- txt 入庫 → 算一檢 → Gist → 資料夾入庫 → Release → Threads → README 表 → SOP 追加
- Gist = Threads = Release = 本地，才算閉合

### 6.7 README 表：7 列格式
- 日期 | 件 | 本文bytes | 一檢 | 三檢 | Gist | Release
- 一檢只寫短碼：前 8 + ... + 後 6
- 三檢寫 — 已放棄，不入，不留空，不塞長串
- Gist / Release 寫裸連結，Threads 放 Release 列第二行

### 6.8 執行原則
- 無可創製，執行規則就行
- 雜湊是熔斷：算不出、驗不了、說不清，就斷掉，不再接回去
- 傻瓜結論顯而易見，能算、能驗、能閉合，才活得下來

## 2026-12-22 daily-9x9 閉合總結 — 2026-12-22 冬月十四
- 條目：2026-12-22_daily-9x9，txt 2333 bytes，一檢 b9deca6f...cf6b6b
- 生成到發行閉合用時：0:08:19（8.3 min），6888104 2026-12-22 03:29:43+08:00 → 5d42c98 2026-12-22 03:38:02+08:00；Release createdAt 2026-12-21T19:31:57Z / 北京 2026-12-22 03:31:57
- Release：v2026.12.22-daily-9x9，Assets PDF + txt
- Threads：https://www.threads.com/share/ENMyieay3

### 問題項 1：表插錯行，行跑到表外變散文字
- 現象：daily-9x9 行插在「冬月十三表」標題前，中間隔空行，表格斷開，GitHub 不認表內行。
- 解決：先刪錯位行，再緊貼冬月十四表最後一行「今日只收不發 4條」後插入，不留空行。驗證：grep + sed 前 30 行看行連續。
- SOP：插錶行一律錨定上一行末尾插入，禁止插到下一表標題前；插完必須 sed 看連續性。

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

## §7 發佈事故規避（2026-12-22 trump-gop 條）

### 7.1 一檢演算法禁令
- 一檢一律用 `sha512sum`，禁止用 `sha256`、`sha1`、`md5` 當一檢。
- 判定只看長度：`sha512 = 128 位十六進制`，`sha256 = 64 位`，`sha1 = 40 位`。
- 任何一檢若不是 128 位，直接作廢，不修補、不沿用舊連結。

### 7.2 一檢必須重算，不准只看格式
- 發佈前必須執行：`head -n -1 <檔案> | sha512sum`，結果必須等於檔案尾行的一檢。
- `manifest` 的 `lines` 必須等於 `wc -l` 的實際行數。
- Gist / Release / Threads 三處的一檢，必須是同一串，不一致就停發。

### 7.3 廢版必須斷鏈，不准留舊連結流傳
- 一檢作廢後，舊 Gist / 舊 Threads / 舊 Release 一律標註作廢，不再轉發。
- 新版必須用新版本號（例如 `r1`）、新 Threads、新連結，舊連結不准當新版用。

### 7.4 SOP §6.5 閉合檢查清單
- 發佈完成前，必須同時具備：`README.txt`、`manifest.txt`、`statement.txt`、正文 `.txt`、`.typ`、`.pdf`。
- 資料夾 `README.txt` 與根 `README.md` 必須同時補上：Gist、Release、Threads 三個連結。
- 缺任何一項，不准說「閉合」，必須補齊後再推一次並貼 `git log`。

### 7.5 本條事故對照
- 第一版 `trump-gop` 用 `sha256`（64 位），一檢 `38455107...` 已作廢；重發 `r1` 改 `sha512`（128 位），一檢 `de262d24...27d`。
- 舊 Threads 貼的是廢版，已停用；新 Threads `r1`：`https://www.threads.com/share/Gc5eGOiyI`，`ce506af` 已推。
- `2026-12-22_daily-9x9` Gist 一檢 `b9deca6f...6b6b` 經 `head -n -1 | sha512sum` 重算通過，`lines: 20` 與 `wc -l` 一致。

## 2026-12-22 10:55  small-crypto-20261222 執行錯誤總結 / 優化流程

### 錯 1：PDF 無聲明
- 現象：PDF 最後無 Statement，txt 有 statement.txt 但 typ 沒拼進去
- 修正：typ 末尾 `#pagebreak()` + `Statement / 聲明` + statement.txt 全文，再 compile
- SOP：以後 PDF 必須含聲明頁，`pdftotext | grep Statement` 必驗

### 錯 2：一檢 128 位出邊
- 現象：聲明頁 128 位 hex 一行出邊
- 修正：typ 裡 128 位拆 4 行，每行 32 字；typ 長行 >90 字自動斷行；txt 原版不動
- SOP：`grep -n 930437ec typ` 必須是 4 行，`pdftotext | grep -A4 一檢` 驗 4 行

### 錯 3：Gist 傳 PDF 失敗
- 現象：`gh gist create ... pdf` 報 `binary file not supported`
- 修正：Gist 只放 txt：txt + manifest + statement + README.md；PDF 走 Release
- SOP：Gist 永不放 PDF

### 錯 4：TLS unexpected eof
- 現象：`git push` 報 TLS connect error
- 修正：重推一次 `git push || git push`，不改配置
- SOP：TLS 抖動先重試，不動遠端 / 不動證書

### 錯 5：README 放錯表
- 現象：小幣種誤入冬月十四表，十四已完稿封表，此件是入十五內容
- 修正：從十四表刪出，移至十五表 CATFI 行後；留歷史思考註解，不刪原令
- SOP：表按批次不按日曆日期；十四封表不動；放錯表要留 `<!-- 歷史思考 -->`，不改歷史

### 錯 6：git add 誤傷別件
- 現象：`git status` 一堆 SOP.bak / release-assets / usdc-china 等未入庫文件
- 修正：永不 `git add .`，只 `git add README.md <件名>/`
- SOP：`git add` 必須帶件名，推前 `git diff --stat` 只看本件

### 錯 7：Download 看到舊版
- 現象：`~/Download` 是新版 290K，`/sdcard/Download` 是舊版 288K，手機檔案 App 看的是後者
- 修正：兩個位置都 `cp -f` 蓋，`ls -lh` 兩邊都要是新版
- SOP：PDF 改後，`~/Download` + `/sdcard/Download` 雙蓋，驗 `pdftotext | grep Statement`

### 本件閉合清單
- txt 12000 漢字，CHECK PASS，一檢 930437ec...11d8
- Gist：https://gist.github.com/taiiyang/260034bdce6affff02d28e5888cdc9bb
- Release：https://github.com/taiiyang/taiyi-sheng-shui/releases/tag/small-crypto-20261222
- README：冬月十五表，小幣種行
- Threads：https://www.threads.com/share/ITy5kgpa_
- Download：雙位置 290K 新版


## 禁隨便開倉 (2026-12-22 補，Bloomberg 2026 Old Money 教訓)
- 禁止為單本書 / 單篇文章隨便開新倉 (如 bloomberg-2026-old-money 屬錯倉)。
- 所有書一律入主倉 taiyi-sheng-shui 當文件夾：taiyi-sheng-shui/<書名>/，內含 txt + typ + pdf + manifest + statement + README。
- Gist / Release 仍可單本發，但 Git 倉只用主倉。
- 開新倉須先經主人明確同意，否則一律不開。
- 錯倉處理：搬回主倉，驗證 sha512 一致後，再刪錯倉。

## 禁隨便開倉 (2026-12-22 補，Bloomberg 2026 Old Money 教訓)
- 禁止為單本書 / 單篇文章隨便開新倉 (如 bloomberg-2026-old-money 屬錯倉)。
- 所有書一律入主倉 taiyi-sheng-shui 當文件夾：taiyi-sheng-shui/<書名>/，內含 txt + typ + pdf + manifest + statement + README。
- Gist / Release 仍可單本發，但 Git 倉只用主倉。
- 開新倉須先經主人明確同意，否則一律不開。
- 錯倉處理：搬回主倉，驗證 sha512 一致後，再刪錯倉。

## zcash-pq-20261223
Gist: https://gist.github.com/taiiyang/9ea2808787c8db892608f350a27533d6
Release: https://github.com/taiiyang/taiyi-sheng-shui/releases/tag/zcash-pq-20261223
Threads: https://www.threads.com/share/F_mM_0-NM

## 2026-12-24 實踩：拼版 + README 去重

### 1. A5 逆時針 90° 兩兩拼 A4
- 不裝 `pymupdf`，`pip` 取消了就不裝
- 先驗：`pdfinfo xxx.pdf | grep Pages` + `python3 -c "import pypdf; print('pypdf ok')"`
- `pypdf ok` 就用 `pypdf`，`PyPDF2` 沒有、`pdfjam` 沒有都不用管
- 做法：`Transformation(ctm=(0, s, -s, 0, e, f))`，`s=min(595/sh, 420/sw)`，上槽 `slot_y=421`，下槽 `slot_y=0`
- 驗：`src pages: 4` → `dst pages: 2`，兩邊 `sha512sum` 一樣才算成
- 只放手機 Download，不進 Git、不進 Release

### 2. 文件找不到
- 錯：`ls: cannot access '/sdcard/Download/xxx.pdf': No such file`
- 查：拼版輸出在 `~/Downloads/`，不是 `/sdcard/Download/`，要 `cp` 過去才有
- 驗：`ls -lh ~/Downloads/xxx.pdf /sdcard/Download/xxx.pdf` + `sha512sum` 兩邊對

### 3. README 去重，留正確的
- 原則：留 `r1 CHECK PASS`，刪舊的 `3180漢字` 那條
- 先備份：`cp README.md README.md.bak`
- 刪：`python3 -c` 過濾 `('shelun-20261224：' in l and '3180' in l)`，不要用 `sed` 全刪，會誤傷 `r1`
- 驗：`grep -n "shelun-20261224" README.md` 只剩 `r1`，`git diff` 只少 1 行
- 推：`git add README.md` + `commit "README：刪重複舊條，留 shelun-20261224-r1 CHECK PASS"` + `push`
- 驗：`1 file changed, 1 deletion(-)`，`log` 對上才結案

### 4. 通用排錯口訣
- 報錯先貼 `Pages + ok + which`，不要先裝包
- 刪之前先 `grep -n` + `cp .bak` + `git diff`，刪錯還能回
- 推之前先 `git diff` 只看自己改的那幾行，多一行都不推

- 2026-12-24 04:51 CST 補原則：買下是抵消的過程，不要太用力。用力買，買來的還是損耗。
Threads: https://www.threads.com/share/QJdzKYKUY
Threads release v20261224 回覆1: https://www.threads.com/share/BqldGe_4DW

## 執行記錄 2026-12-25 05:24 rite-reason-20261225
- 用時：04:40下令，05:17 PDF編成（29頁），約05:24 Threads已發；全套約44分鐘，發佈閉環約7分鐘。
- 順利：32009漢字32段，一檢f3785381，豆腐0，CHECK PASS，Gist 98b492d8，Release資產5件，提交4ec2f1a/97d010a/d713a7a/b364479。
- 問題1：manifest無release欄，斷言失敗，根表先行提交造成分兩次回填。修正：回填前先cat manifest/README確認欄位格式，缺欄則追加，不假設待建字串。
- 問題2：Gist raw緩存未更新，diff誤報。修正：PATCH後以gh api讀files content驗證，不只靠raw。
- 問題3：Threads草稿誤貼終端機。修正：草稿須明標貼去Threads App、勿貼終端機；誤貼無害，未執行。
- 問題4：冬月十七表欄位與新套不合。修正：新批次在置頂另建新表，舊表不動。

## 執行記錄 2026-12-30 正文體驗證 suanhua-20261228
### 1. 憑證算法
- 末行哈希是正文體自證，不入算；補記在正文體內
- 先讀manifest.txt取body_bytes與sha512兩欄，禁止猜截點
- 驗證: head -c <body_bytes> <txt> | sha512sum
- 結果與manifest的sha512全串一致，且wc -c等於manifest的bytes，簽收成立
### 2. 判例
- 2026-12-30實測: body_bytes 143030，哈希32ccb77b全串一致，bytes 143159吻合
- 誤判根源: 對全檔及去補記截點算哈希，皆不中，誤定性脫鉤
- 對不上先查manifest登記，禁止直接定性脫鉤或重簽
### 3. 通用原則
- 憑證須自帶驗法，manifest加verify行寫明指令
- 機械智慧只執行不推理，算法寫在憑證旁邊，不靠理解
