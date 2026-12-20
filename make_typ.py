import hashlib, re
b=open('hu-ccp.txt','rb').read()
h1=hashlib.sha512(b).hexdigest()
h=h1
for _ in range(2):
    h=hashlib.sha512(bytes.fromhex(h)).hexdigest()
h3=h
print('一檢',h1); print('三檢',h3)
def esc(s):
    return re.sub(r'([\\#\$\@\<\>\*\_\`\~\[\]])', r'\\\1', s)
lines=[esc(x.rstrip()) for x in b.decode('utf-8').splitlines()]
body='\n\n'.join(x for x in lines if x.strip())
tail=f'''
#pagebreak()
附錄 終句

sha-512 第一遍 {h1[:64]} {h1[64:]}

sha-512 第三遍 {h3[:64]} {h3[64:]}

評論

前版PDF字體未嵌入。本版按規格重排，A4、Noto Sans CJK TC 12號、原文本直排，結尾只留一檢與三檢，二檢四檢不入PDF。一檢為hu-ccp.txt原文bytes之sha-512，三檢為一檢摘要bytes再連續sha-512兩遍。正文一字未動，bytes與雙檢仍以TXT為準，PDF只是可讀載體，驗收回TXT。

免責立場聲明：本檔僅作為參考資料，以免誤導讀者，編製者已充分考慮包括中華人民共和國法律在內之各地現行法律實際，力求只陳事實、只引公開出處；如任何地區法律對本檔內容之閱讀、持有或傳播有不同規定，讀者應依所在地法律行事，閱讀取捨自主，轉發責任自負，編製者不承擔因誤讀、誤判、斷章取義、二次加工所生之任何責任。傳播限定：只准原檔整體轉發，須連同Gist連結一併保留；禁止節錄、改寫、加標題、加評語、拼貼圖片、配樂、配音後再傳播；禁止用於商業宣傳、選舉造勢、募款、引流。
'''
head='#set page(paper:"a4", margin:2cm)\n#set text(font:"Noto Sans CJK TC", size:12pt, lang:"zh")\n#set par(leading:0.9em, spacing:1.2em, justify:true)\n'
open('hu-ccp.typ','w',encoding='utf-8').write(head+body+'\n'+tail)
print('typ ok')
