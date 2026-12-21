import sys,re
slug=sys.argv[1]
t=open(slug+'/'+slug+'.txt',encoding='utf-8').read()
s=open(slug+'/statement.txt',encoding='utf-8').read()
def esc(x):
    for a in '\\#$@[]*_`<>':
        x=x.replace(a,'\\'+a)
    return x
def br(line):
    # 長串每32字斷行，防溢出
    p=line.split(' ',1)
    if len(p)<2 or len(p[1])<40:
        return line
    return p[0]+' '+' '.join(p[1][i:i+32] for i in range(0,len(p[1]),32))
def zw(x):
    # 長串每16字加零寬空格，可斷行
    return re.sub(r'([0-9a-zA-Z]{16})(?=[0-9a-zA-Z])',lambda m:m.group(1)+chr(0x200b),x)
paras='\n\n'.join(zw(esc(p)) for p in t.split('\n\n'))
stmt='\n\n'.join(zw(esc(br(l))) for l in s.strip().split('\n') if l.strip())
typ='''#set page(paper:"a4",margin:2.5cm)
#set text(font:"Noto Sans CJK TC",size:12pt)
#set par(leading:0.9em,spacing:1.2em,justify:false)
#show heading: set text(size:12pt,weight:"bold")
#show strong: set text(size:12pt)
#show emph: set text(size:12pt)
'''
open(slug+'/'+slug+'.typ','w',encoding='utf-8').write(typ+paras+'\n\n'+stmt+'\n')
print(slug,'typ ok')
