from reportlab.lib.pagesizes import A4
from reportlab.lib.units import mm
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.enums import TA_JUSTIFY
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
import html
from reportlab.pdfbase.cidfonts import UnicodeCIDFont; pdfmetrics.registerFont(UnicodeCIDFont('STSong-Light'))
s=ParagraphStyle('b', fontName='STSong-Light', fontSize=10.5, leading=17, alignment=TA_JUSTIFY, spaceAfter=6)
story=[]
for line in open('hu-ccp.txt', encoding='utf-8'):
    line=line.strip()
    story.append(Paragraph(html.escape(line), s) if line else Spacer(1,4))
SimpleDocTemplate('hu-ccp.pdf', pagesize=A4, leftMargin=20*mm, rightMargin=20*mm, topMargin=18*mm, bottomMargin=18*mm,
 title='胡蘭成與中共交往實值調查', author='taiiyang').build(story)
print('ok')
