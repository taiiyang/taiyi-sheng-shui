#set page(paper:"a4",margin:2.5cm)
#set text(font:"Noto Sans CJK TC",size:12pt)
#set par(leading:0.9em,spacing:1.2em,justify:false)
#show heading: set text(size:12pt,weight:"bold")
#show strong: set text(size:12pt)
#show emph: set text(size:12pt)
本文件所編者，非一篇文章之定稿，亦非一項產品之宣傳，而是一條可以由陌生人親手重跑的驗收鏈。鏈的起點是一份主檔，鏈的中段是核驗工具，鏈的末端是公示案例。三者放在同一公開頁面，任何人取得地址，即可下載、執行、比對，不必信任作者的口頭保證，也不必向作者索取私下副本。所謂可驗收，就是把我說它沒有被改，換成你自己算，算完與公示值相同。

主檔名為 seal-page.md，意為封印頁。它承載門禁驗收的正文，字節數與哈希值被寫入清單。清單名為 manifest.txt，只做一件事，記錄主檔在封印時刻的 SHA-512 值。日後主檔若被改動一字、一空格、一換行，重新計算的哈希必然不同，清單即成為對照的錨。錨不證明內容正確，只證明內容未變。正確與否由讀者判斷，未變與否由哈希回答。兩件事分開，驗收才不含糊，爭論才有落點。

核驗工具名為 verify.py。它讀入指定檔案的原始字節，不做編碼轉換，不修剪空白，不補換行，因為任何好心的加工都會改變被驗對象。它以三條獨立路徑計算同一哈希，其一用 Python 標準庫 hashlib，其二調用系統命令 sha512sum，其三調用 openssl。三條路徑出自不同實現，若三者一致，可排除單一工具出錯或被做手腳的疑慮。若三者不一致，輸出直接顯示差異，不掩蓋，不折衷，不替讀者下結論。

三方一致之後，還有第二重比對，與清單比對。驗主檔時，應當與清單一致，顯示通過。驗其他文本時，不應與清單一致，顯示非主檔文本。這一區分很重要。許多驗收失敗並非工具錯誤，而是拿錯對象，把案例文本當主檔，把草稿當定稿，把轉貼時被加了空格的版本當原文。輸出把兩重結果分行寫明，讀者一眼可知自己驗的是什麼，通過的是哪一重，未通過的又是哪一重。

調用工具名為 fetch\_verify.py。它的存在，是為了讓本地不必預存任何檔案。執行時，它先把使用者給定的原文寫入文本檔，再從公開頁面下載最新的 verify.py 與 manifest.txt 到臨時目錄，隨即調用主檔工具完成三檢，最後刪除臨時目錄。換言之，驗收邏輯永遠取自公示版本，而非某人硬碟裡來歷不明的舊副本。工具本身也在同一頁面，讀者可先審其源碼，再決定是否執行，審與跑的次序由讀者掌握。

輸出格式經過刻意設計，每一行都有用途。第一行是原文，使讀者確認被驗的正是自己所見的文字，而非編號或代稱。第二行是字節數，使空格與換行這類肉眼難辨的差異先暴露出來。中文一字通常三字節，三字九字節，二十三字六十九字節，字節數對不上，哈希必對不上，可先查原文是否被轉貼加工。接著是公示頁地址與兩個原始檔地址，使輸出本身攜帶出處，截圖或轉貼之後仍可溯源。

再往下是三行哈希，逐行標明來源。哈希長一百二十八個十六進制字符，肉眼無法逐字核對，故工具代為比對並給出中文結論，核驗結果三方一致驗證通過，或三方不一致驗證失敗。中文結論不是裝飾，而是讓不熟悉英文輸出的讀者也能驗收。工具若只給英文真假，許多人只能抄錄不能判斷。把結論寫成母語，驗收的門檻才真正降低，公示才不只是給工程師看的儀式。

最後一行是還原指令。它把本次執行的原文嵌入命令，讀者複製貼上，即可在自己機器上重現同一輸出。還原指令必須與原文逐字相同，多一空格，字節數即變，哈希即變，案例中曾出現折行顯示造成的假空格，靠字節數與哈希當場識破。這正是設計的用意，任何轉述中的偏差都會在重跑時現形，不必爭辯誰記錯，只需看誰的輸出與公示值相同。

案例有二，皆公示於同一頁面評論。第一例原文什麼事，三字九字節，三方哈希相同，證明最短文本亦可完整驗收，流程不因文本短而省略步驟。第二例原文穿透結界的可驗收輸出動作，可以效仿，公示於此，二十三字六十九字節，三方哈希相同，並同步發到 Threads 舊帖之下作評論，使社交平台上的讀者能循連結回到公示頁，公示頁上的讀者也能循案例找到社交出處，兩處互指，不孤懸。

為何要公示於社交平台。公示頁適合存檔與執行，卻不易被路人看見。社交帖適合傳播，卻易被刪改、限流、沉底。兩者結合，帖文負責讓人知道有此事，公示頁負責讓人驗證此事。帖文中寫明哈希與還原指令，即使帖文日後被刪，已抄錄哈希的人仍可驗。即使公示頁日後變動，帖文中的舊哈希仍是對照。沒有一處是絕對權威，兩處互為見證，這正是去中心驗收的樸素形態。

本編 seal.txt 是把上述全部材料編為一份純文本，檔名取英文短名 seal，意為封印，方便在任何系統中輸入與傳輸。編入的內容包括來源地址、社交連結、倉庫中全部檔案的原文，以及兩條案例評論的全文。編為一份的理由是，單檔最易保存、轉寄、備份，不依賴目錄結構，不依賴特定平台的瀏覽界面。拿到這一份的人，即使原公示頁消失，也握有重建全鏈所需的每一塊材料。

重建的方法並不複雜。把編中各檔案按標題拆回原名，把主檔與清單放同一目錄，運行核驗工具驗主檔，應得三方一致且與清單一致。再運行調用工具驗任一案例原文，應得與評論中相同的哈希。兩步皆合，說明重建無誤。若一步不合，先查字節數，再查原文空格與換行，最後查檔案是否拆錯邊界。排查次序寫在此處，使後來者不必從零摸索，也不必猜測作者當年的環境。

須說明本鏈的邊界。哈希證明未變，不證明真實。原文可以是謊言，哈希照樣通過。工具證明計算一致，不證明作者可信。公示證明某時某刻有此文本，不證明文本所述之事曾經發生。把邊界說清，不是削弱本鏈，而是防止它被誤用為萬能背書。驗收只回答一個問題，你手中的這一份，與公示的那一份，是否逐字節相同。其餘問題，仍須靠證據、常識與判斷。

亦須說明執行安全。調用工具會從網路下載程式並執行，讀者應先打開源碼看清它做什麼，再決定運行。源碼短小，一屏可讀完，只下載兩個公示檔案，只寫一個文本檔，只調用核驗工具，不讀取其他目錄，不上傳任何資料。短小本身是安全設計，長而複雜的工具難以審查，難以審查的工具不應要求陌生人信任。效仿者應守此原則，工具越短，越可驗，越可傳。

效仿的方法，任何人皆可照做。先寫一份主檔，內容自定。算其哈希，寫入清單。寫核驗工具，三路計算，雙重比對，中文結論。寫調用工具，線上取檔，臨時執行，輸出原文、字節、地址、哈希、結論、還原指令。把全部檔案放同一公開頁，跑一短例一長例，案例作評論公示。再把地址與哈希發到社交平台，使傳播與存檔互指。至此，一條屬於效仿者自己的驗收鏈即告成立，不需許可，不需付費。

效仿時最易出錯之處有三。一是原文帶尾隨換行，編輯器自動添加，字節數多一，哈希全變，須以不加換行的方式寫入並核字節數。二是轉貼時全形半形互換，標點看似相同，字節不同，須以還原指令中的原文為準，不以截圖為準。三是清單未隨主檔更新，主檔改了，清單還是舊值，驗收必然失敗，此時應判斷是主檔被篡改，還是正當修訂未更新清單，並在評論中說明修訂理由，留下新舊哈希對照。

修訂並非禁忌，隱瞞修訂才是。主檔可以改，清單可以更新，工具可以升級，但每一次變更都應留下提交記錄與說明，使後來者能追溯哪一版對應哪個哈希。公開頁的版本歷史自動保存每次提交，舊版仍可取回比對。這使封印不是把文本釘死，而是把每一版都釘住，改動可以發生，抹除不能發生。能改而不能抹，正是公示存檔與私下文件最根本的區別。

本說明寫三千六百漢字，不是為了湊數，而是把設計理由、操作次序、邊界與排查一次說清，使 seal.txt 不只是一堆檔案的拼接，而是一份自帶說明書的封印。讀者只拿到這一份，也能明白每份材料為何存在、如何重跑、錯時如何查。說明與材料同檔，材料為說明作證，說明為材料引路。日後若有人效仿此法編自己的封印檔，建議亦附長說明，短說明只能交代是什麼，長說明才能交代為什麼。

最後重申公示的意義。穿透結界者，不是繞過規則，而是讓驗收穿過平台、帳號與私交的結界，落到任何陌生人手裡。動作可驗收，輸出可重跑，原文可還原，地址可溯源，四者齊備，公示才算完成。作者在此公示，讀者在此驗收，效仿者在此起步。此頁不要求信任，只提供方法。信與不信，由你算完之後自己決定。

補記一，關於字節。文本在螢幕上是字形，在檔案裡是字節，哈希算的是字節，不是字形。同一個字形可以有不同編碼，同一編碼可以有不同字體，驗收只認字節，故原文必須以 UTF-8 寫入，不加 BOM，不轉換換行。Windows 的回車換行與 Unix 的換行只差一字節，哈希卻全然不同。

補記二，關於時間。公示頁與社交帖都帶時間戳，時間戳由平台記錄，作者不能自填。先寫後發、寫好久藏、臨發改定，三者在驗收上無區別。需要證明先後者，應在每一版公示時都留下哈希，使時間線由多次公示拼成，而非靠一次聲稱。鏈越密，倒填的空間越小。

補記三，關於刪除。對策是多處備份與他人抄錄，哈希短而易抄，抄下哈希的人越多，刪改越難無痕。本編成一份純文本，正是為備份而設，任何人下載保存，即多一處見證。封印的強度不在一處堅固，而在多處分散，刪一處，餘處仍可對照。

補記四，關於命名。說明用中文，檔名用英文，各取其便。效仿者命名時守三則，短、全小寫、無空格，副檔名如實標明內容，文本就是 txt，程式就是 py，不以改名掩蓋性質，誠實命名也是驗收的一部分。

補記五，關於離線。線上調用方便，卻依賴網路與平台存活。離線驗收只需主檔、清單、核驗工具三件，皆在本編之中，拆出即可在無網環境重跑。建議驗收者兩法都試，線上法證公示版本，離線法證備份版本，兩法哈希相同，說明線上與備份未分叉。若平台倒閉，離線法仍在，鏈不斷。設計時同時留線上與離線兩條路，是為存活而非炫技。

補記六，關於讀者。驗收的讀者分三層，路人看中文結論與字節數，進階者重跑還原指令，工程者審源碼與三路實現。輸出同時照顧三層，不是冗餘，而是分工。好的公示不挑讀者，讓每層人都能驗到自己能驗的那一層，並知道更深一層的入口在哪裡，入口就是地址與源碼。

補記七，關於作者。作者在本鏈中不享有特權，作者改檔，清單即對不上，作者刪帖，備份即成對照，作者聲稱，哈希不附和。作者唯一能做的是把材料放齊、把說明寫清、把案例跑真。權威從作者身上卸下，落到可重跑的程序上，這是本法與傳統背書的分野。

補記八，關於終點。本鏈沒有終點，只有下一位效仿者。他編自己的主檔，算自己的哈希，公示自己的案例，再被他的讀者驗收。方法傳下去，文本各不同，格式漸成慣例，慣例漸成默契。默契不是組織，不需章程，只需每個人輸出時都帶原文、字節、地址、哈希、結論、還原指令六件。六件齊備者，陌生人可驗。六件缺失者，自行補齊再公示。此為全篇結語。SHA-512 three-way verification bundle
Source: https://gist.github.com/taiiyang/b216b1ff3d3d65b1​ac8f092e1c5e7160
Threads: https://www.threads.com/share/G2FhjH8YS

===== SOP.md =====
\# SOP: SHA-512 門禁驗收與公開公示

\#\# 1. 封主檔
- 主檔定稿後不再改動，記錄字節數: wc -c \<主檔\>

\#\# 2. 三方校驗
- sha512sum \<主檔\>
- openssl dgst -sha512 \<主檔\>
- python3 -c "import hashlib,sys;print(hashlib.sha512(open(sys.argv\[1\],'rb').read()).hexdigest())" \<主檔\>
- 三值逐字一致才通過

\#\# 3. 寫 manifest
- 內容: 主檔名、字節、三方哈希、校驗結論、Gist 連結
- manifest 不含自身哈希，主檔哈希不因 manifest 變動

\#\# 4. 公開公示
- gh gist create \<主檔\> manifest.txt --public --desc "SHA-512 門禁驗收"
- 注意: secret 建成後不能改公開，只能新建 public
- 新頁網址回填 manifest 的 Gist 行，clone 後 cp、commit、push
- 舊 secret 頁刪除: gh gist delete \<舊id\>

\#\# 5. 公告
- Threads 發文: 主檔名、字節、三方工具、全串哈希、Gist 連結
- 發後回傳連結，核對哈希無截斷、預覽卡正常

\#\# 6. 接手驗證
- 開 Gist，下載主檔，重算 SHA-512
- 與 manifest 三值對照，一致即接續

\#\# 本次實例
- 主檔: seal-page.md，798 字節
- SHA-512: 7716b0b866406e39​051f6b3d8540c608​f1fa2912d77b9d8e​6a3a31689b745ffc​074d66d11430ad95​4db3262202c8c03e​ac04afb639edc018​6fdb4587c6992538
- Gist: https://gist.github.com/taiiyang/b216b1ff3d3d65b1​ac8f092e1c5e7160
- Threads: https://www.threads.com/share/EJ1omEOEZ

\#\# 更正 2026-12-28: 主檔換 verify.py
- 主檔: verify.py，649 字節，三方檢工具本身為主檔
- SHA-512: 31c70363231fe5f5​badd240aad440946​5a03483156b1ba46​07e8ea48f665d0b1​01b57be6a2bb466b​445db84c1aa567e4​378020eb18aaa7a6​791f190a285a2250
- manifest.txt 已全文替換，提交 3734377
- seal-page.md 留頁上，不再是主檔
- 自檢: python3 verify.py verify.py，雙 True

===== fetch\_verify.py =====
import pathlib, subprocess, sys, tempfile, urllib.request
PAGE = "https://gist.github.com/taiiyang/b216b1ff3d3d65b1​ac8f092e1c5e7160"
RAW = "https://gist.githubuserconten​t.com/taiiyang/b216b1ff3d3d65b1​ac8f092e1c5e7160/raw"
text = sys.argv\[1\] if len(sys.argv) \> 1 else "什麼事"
target = pathlib.Path.home() / "text.txt"
target.write\_text(text, encoding="utf-8")
print(f"原文: {text}")
print(f"字節: {len(text.encode())}")
print(f"Gist頁: {PAGE}")
print(f"主檔verify.py: {RAW}/verify.py")
print(f"manifest: {RAW}/manifest.txt")
with tempfile.TemporaryDirecto​ry() as tmp:
    for name in ("verify.py", "manifest.txt"):
        urllib.request.urlretrieve(f"{RAW}/{name}", f"{tmp}/{name}")
    out = subprocess.check\_output(\["python3", "verify.py", str(target)\], cwd=tmp, text=True)
print(out, end="")
print("核驗結果: 三方一致，驗證通過" if "three-way match: True" in out else "核驗結果: 三方不一致，驗證失敗")
print("manifest核驗: 與主檔記錄一致" if "match manifest: True" in out else "manifest核驗: 非主檔文本，不對 manifest")
print(f"還原指令: python3 fetch\_verify.py '{text}'")

===== manifest.txt =====
SHA-512 門禁驗收 manifest
主檔: verify.py
字節: 649
hashlib: 31c70363231fe5f5​badd240aad440946​5a03483156b1ba46​07e8ea48f665d0b1​01b57be6a2bb466b​445db84c1aa567e4​378020eb18aaa7a6​791f190a285a2250
sha512sum: 31c70363231fe5f5​badd240aad440946​5a03483156b1ba46​07e8ea48f665d0b1​01b57be6a2bb466b​445db84c1aa567e4​378020eb18aaa7a6​791f190a285a2250
openssl: 31c70363231fe5f5​badd240aad440946​5a03483156b1ba46​07e8ea48f665d0b1​01b57be6a2bb466b​445db84c1aa567e4​378020eb18aaa7a6​791f190a285a2250
校驗: 三方一致，驗證通過
Gist: https://gist.github.com/taiiyang/b216b1ff3d3d65b1​ac8f092e1c5e7160

===== seal-page.md =====
\# SHA-512 門禁驗收

起了你說
SHA-512: b23f4757c7e5022c​41562a9e3edf6e58​99afa3631b210ed7​269e92b9fa635dc9​fe553c5a4c3ee669​57f30359039be2f5​ed6e95c53c06dffb​1ba3867c65f5738e
校驗: 原文 UTF-8 編碼、12 字節、無換行，sha512sum 與 hashlib 跨實現一致，NIST abc 錨點正確，驗證通過

sha-512不能降維到256因為沒用
SHA-512: ee8b5388e301d888​47ad73c2fe48fb23​bd4dfe399a96c4d0​3d8ef86de9339f9e​96ae1f428b50c5da​d1f7c04f6631b3d5​d2c89519ea4ffaae​aa23bfe96268249f
校驗: 原文 UTF-8 編碼、37 字節、無換行，重算一致，驗證通過

三方校驗: sha512sum / openssl dgst -sha512 / python hashlib，三方同值才過門；錨點 abc = ddaf35a193617aba​cc417349ae204131​12e6fa4e89a97ea2​0a9eeee64b55d39a​2192992a274fc1a8​36ba3c23a3feebbd​454d4423643ce80e​2a9ac94fa54ca49f

===== verify.py =====
import hashlib, pathlib, subprocess, sys
main = sys.argv\[1\] if len(sys.argv) \> 1 else "seal-page.md"
data = pathlib.Path(main).read\_bytes()
h1 = hashlib.sha512(data).hexdigest()
h2 = subprocess.check\_output(\["sha512sum", main\], text=True).split()\[0\]
h3 = subprocess.check\_output(\["openssl", "dgst", "-sha512", main\], text=True).split()\[-1\]
print(f"file: {main} bytes: {len(data)}")
print(f"hashlib:   {h1}")
print(f"sha512sum: {h2}")
print(f"openssl:   {h3}")
print("three-way match:", h1 == h2 == h3)
manifest = pathlib.Path("manifest.txt").read\_text(encoding="utf-8")
print("match manifest:", h1 in manifest and h2 in manifest and h3 in manifest)

===== comments =====
--- comment 6556988 ---
原文: 什麼事
字節: 9
Gist頁: https://gist.github.com/taiiyang/b216b1ff3d3d65b1​ac8f092e1c5e7160
主檔verify.py: https://gist.githubuserconten​t.com/taiiyang/b216b1ff3d3d65b1​ac8f092e1c5e7160/raw/verify.py
manifest: https://gist.githubuserconten​t.com/taiiyang/b216b1ff3d3d65b1​ac8f092e1c5e7160/raw/manifest.txt
file: /data/data/com.termux/files/home/text.txt bytes: 9
hashlib:   aba5e8f21f060233​3ae3c1248a516709​7f1df769cb73da8a​dc8aa452d8c7979a​70c4557ba91c0ccd​5748c6e5f3bf0e02​369e5911b244cb1e​c571ca40054d57b3
sha512sum: aba5e8f21f060233​3ae3c1248a516709​7f1df769cb73da8a​dc8aa452d8c7979a​70c4557ba91c0ccd​5748c6e5f3bf0e02​369e5911b244cb1e​c571ca40054d57b3
openssl:   aba5e8f21f060233​3ae3c1248a516709​7f1df769cb73da8a​dc8aa452d8c7979a​70c4557ba91c0ccd​5748c6e5f3bf0e02​369e5911b244cb1e​c571ca40054d57b3
three-way match: True
match manifest: False
核驗結果: 三方一致，驗證通過
manifest核驗: 非主檔文本，不對 manifest
還原指令: python3 fetch\_verify.py '什麼事'


--- comment 6557019 ---
原文: 穿透結界的可驗收輸出動作，可以效仿，公示於此。
字節: 69
Gist頁: https://gist.github.com/taiiyang/b216b1ff3d3d65b1​ac8f092e1c5e7160
主檔verify.py: https://gist.githubuserconten​t.com/taiiyang/b216b1ff3d3d65b1​ac8f092e1c5e7160/raw/verify.py
manifest: https://gist.githubuserconten​t.com/taiiyang/b216b1ff3d3d65b1​ac8f092e1c5e7160/raw/manifest.txt
file: /data/data/com.termux/files/home/text.txt bytes: 69
hashlib:   a0b454d31c5ad958​24c44702723550f7​3d8b5504a51cee14​bfe9fb2657063ae5​199fd19e456a89b7​c0578da20de8118b​cf1ada41197859aa​735d6a45726b19c1
sha512sum: a0b454d31c5ad958​24c44702723550f7​3d8b5504a51cee14​bfe9fb2657063ae5​199fd19e456a89b7​c0578da20de8118b​cf1ada41197859aa​735d6a45726b19c1
openssl:   a0b454d31c5ad958​24c44702723550f7​3d8b5504a51cee14​bfe9fb2657063ae5​199fd19e456a89b7​c0578da20de8118b​cf1ada41197859aa​735d6a45726b19c1
three-way match: True
match manifest: False
核驗結果: 三方一致，驗證通過
manifest核驗: 非主檔文本，不對 manifest
還原指令: python3 fetch\_verify.py '穿透結界的可驗收輸出動作，可以效仿，公示於此。'
fed7e879c6d9866a​4f5345b6c794a898​fa207a6b519da807​2d9ef633d7230dc2​0541e099f1d38b9a​9c23cc95b8acf698​aefbb118f095e6ca​e177e7dc452048c6


Statement / 聲明

以原版 txt 為準。The original txt prevails.

Body bytes: 19791

一檢 Check-1 sha512: fed7e879c6d9866a 4f5345b6c794a898​fa207a6b519da807 2d9ef633d7230dc2​0541e099f1d38b9a 9c23cc95b8acf698​aefbb118f095e6ca e177e7dc452048c6

僅一檢。Check-1 only.

來源 Source: ~/seal.txt local

Gist: https://gist.github.com/taiiyang /940bca4e01284755​44b99108c86ed38 4

Release: https://github.com/taiiyang/taiy i-sheng-shui/releases/tag/seal-2 0261228
