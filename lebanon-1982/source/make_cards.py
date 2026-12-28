"""Render the 42 event cards as Tabletop Simulator deck sheets.

Card text is read straight from the Lua engine (global.lua), so the cards always match the rules.
Usage: python3 make_cards.py <global.lua> <art-out-dir> <cards-json-out>
Writes LB_cards_1.jpg, LB_cards_2.jpg (7 x 3 grids) and LB_card_back.jpg.
"""
import json, math, os, sys
import cairocffi as cairo
from collections import namedtuple
from lupa import LuaRuntime

_TE = namedtuple('TE', 'x_bearing y_bearing width height x_advance y_advance')
_orig_te = cairo.Context.text_extents
cairo.Context.text_extents = lambda self, s: _TE(*_orig_te(self, s))

SRC, OUT, JOUT = sys.argv[1], sys.argv[2], sys.argv[3]
CW, CH = 560, 784
COLS, ROWS = 7, 3
INK = (0.17, 0.13, 0.10)
PAPER = (0.96, 0.93, 0.85)
LCOL = (0.11, 0.45, 0.22)
ERA_COL = {1: (0.62, 0.16, 0.12), 2: (0.45, 0.33, 0.12), 3: (0.15, 0.36, 0.45)}
ERA_NAME = {1: "ERA I - INVASION", 2: "ERA II - OCCUPATION", 3: "ERA III - WITHDRAWAL"}

# ---- read the cards from the engine
lua = LuaRuntime(unpack_returned_tuples=True)
lua.globals().HEADLESS = True
lua.execute(open(SRC).read())
g = lua.globals()
cards = []
for i in range(1, len(g.ORDER) + 1):
    cid = g.ORDER[i]
    c = g.CARDS[cid]
    opts = None
    if c.opts is not None:
        opts = [(c.opts[k].label, c.opts[k].fx) for k in (1, 2)]
    cards.append(dict(id=cid, era=c.era, title=c.title, date=c.date, ap=c.ap, text=c.text, fx=c.fx,
                      opts=opts, final=bool(c.final), fixed=c.fixed))


def font(ctx, size, bold=False, serif=True, italic=False):
    ctx.select_font_face("Crimson Text" if serif else "Fira Sans",
                         cairo.FONT_SLANT_ITALIC if italic else cairo.FONT_SLANT_NORMAL,
                         cairo.FONT_WEIGHT_BOLD if bold else cairo.FONT_WEIGHT_NORMAL)
    ctx.set_font_size(size)


def wrap(ctx, s, width):
    lines, cur = [], ""
    for w in s.split():
        t = (cur + " " + w).strip()
        if ctx.text_extents(t).x_advance > width and cur:
            lines.append(cur); cur = w
        else:
            cur = t
    if cur:
        lines.append(cur)
    return lines


def para(ctx, s, x, y, width, size, col=INK, bold=False, italic=False, serif=True, lead=1.22, align="left"):
    font(ctx, size, bold, serif, italic)
    for ln in wrap(ctx, s, width):
        e = ctx.text_extents(ln)
        dx = (width - e.x_advance) / 2 if align == "center" else 0
        ctx.move_to(x + dx, y + size)
        ctx.set_source_rgb(*col)
        ctx.show_text(ln)
        y += size * lead
    return y


def fits(c, size):
    """Lay the card out on a scratch surface and report whether it fits."""
    s = cairo.ImageSurface(cairo.FORMAT_RGB24, CW, CH)
    return draw_card(cairo.Context(s), c, size, measure=True) <= CH - 70


def draw_card(ctx, c, size, measure=False):
    col = ERA_COL[c["era"]]
    if not measure:
        ctx.set_source_rgb(*PAPER); ctx.paint()
        ctx.set_source_rgb(*col); ctx.rectangle(0, 0, CW, 70); ctx.fill()
        ctx.rectangle(10, 10, CW - 20, CH - 20); ctx.set_line_width(6); ctx.stroke()
        font(ctx, 22, True, False); ctx.set_source_rgb(1, 1, 1); ctx.move_to(26, 46); ctx.show_text(ERA_NAME[c["era"]])
        if c["final"]:
            font(ctx, 22, True, False); ctx.move_to(CW - 150, 46); ctx.show_text("FINAL CARD")
        else:
            # action points medallion
            ctx.new_path(); ctx.arc(CW - 62, 64, 46, 0, 2 * math.pi); ctx.set_source_rgb(*PAPER); ctx.fill_preserve()
            ctx.set_source_rgb(*col); ctx.set_line_width(7); ctx.stroke()
            font(ctx, 46, True, False); e = ctx.text_extents(str(c["ap"]))
            ctx.set_source_rgb(*INK); ctx.move_to(CW - 62 - e.x_advance / 2, 64 + 16); ctx.show_text(str(c["ap"]))
            font(ctx, 13, True, False); e = ctx.text_extents("ACTIONS")
            ctx.move_to(CW - 62 - e.x_advance / 2, 128); ctx.show_text("ACTIONS")
    y = 92
    y = para(ctx, c["title"], 28, y, CW - 150, 36, INK, bold=True, lead=1.08) + 4
    y = para(ctx, c["date"], 28, y, CW - 56, 22, (0.40, 0.32, 0.24), italic=True) + 10
    if not measure:
        ctx.set_source_rgb(*col); ctx.rectangle(28, y, CW - 56, 4); ctx.fill()
    y += 18
    y = para(ctx, c["text"], 32, y, CW - 64, size, INK, italic=True) + 14
    if not measure:
        ctx.set_source_rgb(*col); ctx.rectangle(28, y, CW - 56, 2); ctx.fill()
    y += 14
    if c["opts"]:
        y = para(ctx, "CHOOSE ONE:", 32, y, CW - 64, size * 0.9, col, bold=True, serif=False) + 4
        for k, (lab, fx) in enumerate(c["opts"]):
            y = para(ctx, ("A" if k == 0 else "B") + ". " + lab, 32, y, CW - 64, size, INK, bold=True) + 2
            y = para(ctx, fx, 48, y, CW - 80, size, INK) + 10
    else:
        y = para(ctx, c["fx"], 32, y, CW - 64, size + 1, INK, bold=True) + 6
    if not measure:
        font(ctx, 15, False, False); ctx.set_source_rgb(0.5, 0.42, 0.32)
        ctx.move_to(28, CH - 26); ctx.show_text("Cedars Under Fire")
        tag = "Then Israel rolls initiative." if not c["final"] else "The game ends."
        e = ctx.text_extents(tag); ctx.move_to(CW - 28 - e.x_advance, CH - 26); ctx.show_text(tag)
    return y


os.makedirs(OUT, exist_ok=True)
info = {}
sheets = [cards[:21], cards[21:]]
for si, group in enumerate(sheets, start=1):
    sheet = cairo.ImageSurface(cairo.FORMAT_RGB24, CW * COLS, CH * ROWS)
    sc = cairo.Context(sheet)
    sc.set_source_rgb(0.2, 0.2, 0.2); sc.paint()
    for k, c in enumerate(group):
        size = 31
        while size > 15 and not fits(c, size):
            size -= 1
        cs = cairo.ImageSurface(cairo.FORMAT_RGB24, CW, CH)
        draw_card(cairo.Context(cs), c, size)
        r, q = divmod(k, COLS)
        sc.set_source_surface(cs, q * CW, r * CH); sc.paint()
        info[c["id"]] = {"sheet": si, "idx": k}
    path = "/tmp/cards_%d.png" % si
    sheet.write_to_png(path)
    from PIL import Image
    Image.open(path).convert("RGB").save(os.path.join(OUT, "LB_cards_%d.jpg" % si), quality=90)

# card back
bs = cairo.ImageSurface(cairo.FORMAT_RGB24, CW, CH)
b = cairo.Context(bs)
b.set_source_rgb(*LCOL); b.paint()
b.set_source_rgb(0.96, 0.93, 0.85); b.set_line_width(10); b.rectangle(22, 22, CW - 44, CH - 44); b.stroke()
# a stylised cedar: three tiers on a trunk
cx = CW / 2
for i, (w, yy) in enumerate([(300, 520), (230, 420), (150, 320)]):
    b.move_to(cx - w / 2, yy); b.line_to(cx, yy - 140); b.line_to(cx + w / 2, yy); b.close_path()
    b.set_source_rgb(0.96, 0.93, 0.85); b.fill()
b.rectangle(cx - 18, 520, 36, 70); b.fill()
font(b, 46, True); t = "CEDARS UNDER FIRE"; e = b.text_extents(t); b.move_to(cx - e.x_advance / 2, 680); b.show_text(t)
font(b, 22, False, False, True); t = "Event card"; e = b.text_extents(t); b.move_to(cx - e.x_advance / 2, 720); b.show_text(t)
bs.write_to_png("/tmp/back.png")
from PIL import Image
Image.open("/tmp/back.png").convert("RGB").save(os.path.join(OUT, "LB_card_back.jpg"), quality=90)
json.dump(info, open(JOUT, "w"), indent=1)
print(len(cards), "cards")
