存檔規格（定版，勿改）
1. 四檢: 一檢=原文全文sha512; 二檢=sha512(一檢文本); 三檢=定稿txt全文sha512; 四檢=sha512(三檢文本)
2. 正文txt: 只留一檢行，結尾不放二三四檢
3. manifest.txt: 四檢齊全全長，含本文bytes、PDF bytes、pdf sha512、來源
4. pdf-statement.txt: 只一檢、三檢兩行
5. PDF: 全文12號字含聲明，長串每32字硬斷行，A4邊距2.5cm，Noto Sans CJK TC
6. Gist同頁三件: 正文txt、manifest.txt、pdf-statement.txt
7. 倉庫: taiiyang/taiyi-sheng-shui，子目錄放txt、manifest、pdf-statement、pdf、README
8. README: 當日冬月表加行，緊貼上一行不空行，列: 日期|件|本文bytes|一檢首8...尾6|三檢首8...尾6|Gist|Release
9. Release: 附件txt、manifest、pdf-statement、pdf，說明用manifest
10. Threads: 一檢三檢全長，Gist、倉庫目錄、Release、來源四連結
