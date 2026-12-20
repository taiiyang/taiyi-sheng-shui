import sys,re
slug=sys.argv[1]
t=open(slug+'/'+slug+'.txt',encoding='utf-8').read()
s=open(slug+'/statement.txt',encoding='utf-8').read()
def esc(x):
    for a in '\\#$@[]*_`<>': x=x.replace(a,'\\'+a)
    return x
def br(line):
    p=line.split(' ',1)
    return line if len(p)<2 or len(p[1])<40 else p[0]+' '+' '.join(p[1][i:i+32] for i in range(0,len(p[1]),32))
zw=lambda x:re.sub(r'([0-9a-zA-Z]{16})(?=[0-9a-zA-Z])',lambda m:m.group(1)+chr(0x200b),x)
paras='\n\n'.join(zw(esc(p)) for p in t.split('\n\n'))
stmt='\n\n'.join(zw(esc(l)) for l in s.strip().split('\n') if l.strip())
typ='#set page(paper:"a4",margin:2.5cm)\n#set text(font:"Noto Sans CJK TC",size:12pt)\n#set par(leading:0.9em,spacing:1.2em)\n'
open(slug+'/'+slug+'.typ','w',encoding='utf-8').write(typ+paras+'\n\n'+stmt+'\n')
print(slug,'typ ok')
# compile: typst compile --font-path ~/.local/share/fonts <slug>/<slug>.typ <slug>/<slug>.pdf
