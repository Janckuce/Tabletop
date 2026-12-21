"""Write the Cedars Under Fire rulebook PDF. Usage: python3 make_rules.py <board.jpg> <out.pdf>"""
import sys, os
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Image, PageBreak
from reportlab.lib.units import cm
from reportlab.lib import colors
sys.path.insert(0, os.path.dirname(__file__))
from rules_text import RULES
from PIL import Image as PI

board, out = sys.argv[1], sys.argv[2]
ss = getSampleStyleSheet()
green = colors.HexColor("#1C6B37")
title = ParagraphStyle("t", parent=ss["Title"], textColor=green, fontSize=26)
h = ParagraphStyle("h", parent=ss["Heading2"], textColor=green, spaceBefore=10)
body = ParagraphStyle("b", parent=ss["BodyText"], fontSize=10.5, leading=14)
bullet = ParagraphStyle("u", parent=body, leftIndent=14, bulletIndent=4)
esc = lambda s: s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")

thumb = "/tmp/rules_board.jpg"
PI.open(board).convert("RGB").resize((1600, 1200)).save(thumb, quality=85)
story = [Paragraph("Cedars Under Fire", title),
         Paragraph("Lebanon against Israel, June 1982 - June 1985. A solo game for Tabletop Simulator: you lead Lebanon, the computer leads Israel.", body),
         Spacer(1, 10), Image(thumb, width=17 * cm, height=12.75 * cm), Spacer(1, 10)]
lines = RULES.strip().split("\n")[2:]
for ln in lines:
    if not ln.strip():
        continue
    if ln[:2].rstrip(".").isdigit() and ". " in ln[:4] and ln.split(". ", 1)[1].isupper():
        story.append(Paragraph(esc(ln), h))
    elif ln.startswith("- "):
        story.append(Paragraph(esc(ln[2:]), bullet, bulletText="\u2022"))
    elif ln.startswith("  "):
        story.append(Paragraph(esc(ln.strip()), ParagraphStyle("i", parent=body, leftIndent=24)))
    else:
        story.append(Paragraph(esc(ln), body))
story += [Spacer(1, 12), Paragraph("Map data: Natural Earth (public domain). Game design, art and code: original.", ParagraphStyle("s", parent=body, fontSize=8.5, textColor=colors.grey))]
SimpleDocTemplate(out, pagesize=A4, leftMargin=2 * cm, rightMargin=2 * cm, topMargin=1.8 * cm, bottomMargin=1.8 * cm,
                  title="Cedars Under Fire - Rules").build(story)
print("ok")
