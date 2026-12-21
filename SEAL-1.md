# SEAL-1 一套內容明細方法及驗收

## 一、文件明細
- 正文TXT: 檔名-日期.txt，bytes、字元、漢字三數
- 一檢檔: 檔名-日期.sha512，四遍sha-512
- 呈現PDF: 檔名-日期.pdf，Typst A4，Noto Sans CJK TC，12pt
- 源PDF: source.pdf，附件備考，不入呈現
- Manifest: manifest.txt，四檢＋源PDF＋呈現PDF＋README sha-512
- Statement: statement.txt，一檢三檢及聲明
- README: 文件夾介紹，日期、字數、鏈接、檢

## 二、方法
- 四檢: 正文逐行加檢，非哈希迭代，第一遍至第四遍
- 正文尾: gist正文尾只放一檢
- PDF結尾: 只留一檢三檢及聲明，二檢四檢不入PDF
- 哈希對象: 倉庫正文不動，gist正文尾加一檢不改哈希對象
- 入表: 結算日入表，檔名日入次日表
- 曆: 冬月初一=12月9日，12月21=冬月十三，12月22=冬月十四，冬至

## 三、驗收細項
- 倉庫: git status --short 為空，文件夾七件齊
- Gist: 四件齊，正文尾一檢，sha512四遍
- Manifest: 源PDF與呈現PDF分行，README sha-512在
- 根README: 冬月表行齊，日期、件、bytes、一檢、三檢、Gist、Release、Threads
- Release: tag可開，資產齊
- Threads: 連結可開
- PDF: 呈現版可開，結尾一檢三檢，字形損耗以TXT為準
- 哈希: 一檢、三檢與表一致
