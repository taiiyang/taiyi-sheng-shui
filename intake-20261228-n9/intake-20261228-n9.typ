#set page(paper:"a4",margin:2cm)
#set text(font:"Noto Sans CJK TC",size:10pt)
#set par(leading:0.8em,spacing:1em,justify:false)
#for line in read("intake-20261228-n9.txt").split("\n") [#line #linebreak()]
#pagebreak()
#for line in read("statement.txt").split("\n") [#line #linebreak()]
