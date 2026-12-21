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
## 3. 五检确定规则
- 设 BODY = txt 去掉那行 一检 sha512: ... 后的全部内容。
- 一检：sha512(BODY)，必须等于 txt 第438行，也等于 manifest 一检。
- 二检：sha512(全文带一检行)，只记录，不拿去对一检。
- 三检：sha512(manifest.txt全文)，验 manifest 有没有被偷改。
- 四检：Gist txt/manifest 与本地 diff 必须空。
- 五检：PDF抽文本 diff 必须空，PDF内一检行必须与 txt 一致。
## 4. 判定
- 五检全过：通过，方可发布。
- 任一检不过：以 txt 为准，只修 manifest/Gist/PDF，不修 txt。
- 出现“旧一检作废”类孤儿值：直接删，不认。
