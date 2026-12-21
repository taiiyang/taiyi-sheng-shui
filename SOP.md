# 太乙生水 - 封裝閉合 SOP

## 0. 原則
- 模板固定，不重寫
- 五檢算完，不再動 PDF
- 倉庫 / Gist / Release 三處五檢一致，才算閉環

## 1. 建件
主題-china-日期/
  主題.typ
  主題.pdf
  主題.txt
  主題.statement.txt
  statement.txt
  README.md
  主題.manifest.txt

## 2. 生成
typst compile 主題.typ 主題.pdf
pdftotext -layout 主題.pdf 主題.txt

## 3. 五檢（按順序）
一檢 = txt 正文 hash
二檢 = 全文含一檢行 hash
三檢 = statement.txt hash
四檢 = manifest 前四項 hash
五檢 = 最終 PDF 重新封裝後 hash，以五檢為準

## 4. manifest
主題.manifest.txt 寫入一檢到五檢，寫完不再動 PDF

## 5. 倉庫
git add -f 主題-china-日期/
git commit -m "主題: PDF 改新模板，重封五檢"
git push
git ls-files 主題-china-日期/

## 6. Gist（不要用 gh gist edit -a，會不覆蓋）
一律用 gh api PATCH gists/<ID> 強制覆蓋 manifest + typ + statement + txt

## 7. Release
同 tag 上傳 PDF + txt + manifest + README

## 8. 驗收
- git ls-files 件數齊
- gh gist view <ID> -f manifest -r | grep 五檢
- Release 五檢 = manifest 五檢 = 本地五檢

## 9. 兩個坑
- gh gist edit -a 不覆蓋已存在文件 -> 用 PATCH
- PDF 只放 Release，倉庫缺 PDF -> git add -f 強制進倉庫
