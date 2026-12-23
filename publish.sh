#!/bin/bash
# publish.sh <目錄名> --check
# 只做檢查清單，不推、不發、不寫 GitHub
# 檢查全過，才由人確認發；有一項不過，直接停
set -u
D="${1:-}"
[ -z "$D" ] && { echo "用法: ./publish.sh <目錄名> --check"; exit 1; }
[ "$2" != "--check" ] && { echo "只允許 --check 空轉，不做發佈"; exit 1; }
[ -d "$D" ] || { echo "FAIL: 目錄不存在 $D"; exit 1; }
FAIL=0
ok()   { echo "OK:   $1"; }
bad()  { echo "FAIL: $1"; FAIL=1; }

# 1. 三件套
for f in "$D"/*.txt "$D"/*.pdf "$D"/README.txt "$D"/manifest.txt "$D"/statement.txt; do
  [ -f "$f" ] && ok "存在 $f" || bad "缺失 $f"
done

# 2. 一檢：尾行必須是 128 位，且 head -n -1 重算一致
TXT=$(ls "$D"/*.txt | grep -v README | grep -v manifest | grep -v statement | grep -v for_pdf | head -n 1)
LAST=$(tail -n 1 "$TXT" | tr -d ' \n')
CALC=$(head -n -1 "$TXT" | sha512sum | cut -d' ' -f1)
[ "${#LAST}" = "128" ] && ok "尾行一檢 128 位" || bad "尾行一檢不是 128 位，長度 ${#LAST}"
[ "$LAST" = "$CALC" ] && ok "head -n -1 重算一致" || bad "一檢重算不一致"

# 3. manifest / statement 一檢必須等於尾行
grep -q "$LAST" "$D"/manifest.txt && ok "manifest 一檢一致" || bad "manifest 一檢不一致"
grep -q "$LAST" "$D"/statement.txt && ok "statement 一檢一致" || bad "statement 一檢不一致"

# 4. PDF 版式：typ 必須是 justify:false
TYP=$(ls "$D"/*.typ | head -n 1)
grep -q "justify:false" "$TYP" && ok "typ justify:false 左對齊" || bad "typ 不是 justify:false"
grep -q "justify:true" "$TYP" && bad "typ 還有 justify:true" || ok "typ 無 justify:true"

# 5. PDF 時間戳必須新於 typ，否則就是沒重編
[ "$D"/*.pdf -nt "$TYP" ] && ok "PDF 新於 typ，已重編" || bad "PDF 舊於 typ，沒重編"

echo "---"
[ "$FAIL" = "0" ] && echo "CHECK PASS：全部通過，由人確認後才發" || echo "CHECK FAIL：停，不准發"
exit $FAIL
