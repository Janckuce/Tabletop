"""Render the Cedars Under Fire board, markers and table art.

Usage: python3 make_board.py <natural-earth-geojson-dir> <art-out-dir> <coords-json-out>
Map data: Natural Earth (public domain). Rivers not in Natural Earth are traced by hand.
"""
import json, math, sys, os
import cairocffi as cairo
from collections import namedtuple
_TE = namedtuple('TE', 'x_bearing y_bearing width height x_advance y_advance')
_orig_te = cairo.Context.text_extents
cairo.Context.text_extents = lambda self, s: _TE(*_orig_te(self, s))
from shapely.geometry import shape, box, Polygon, LineString
from shapely.ops import unary_union
sys.path.insert(0, os.path.dirname(__file__))
from gamedata import *

GEO, OUT, COORDS = sys.argv[1], sys.argv[2], sys.argv[3]
os.makedirs(OUT, exist_ok=True)
W, H = BOARD_W, BOARD_H

SEA = (0.62, 0.74, 0.80)
PARCH = (0.93, 0.89, 0.79)
INK = (0.17, 0.13, 0.10)
LEB = (0.84, 0.90, 0.76)
ISR = (0.86, 0.88, 0.93)
SYR = (0.92, 0.86, 0.74)
OTHER = (0.90, 0.87, 0.80)
LCOL = (0.11, 0.45, 0.22)   # Lebanese side colour
ICOL = (0.15, 0.30, 0.62)   # Israeli side colour
RED = (0.62, 0.12, 0.12)

surf = cairo.ImageSurface(cairo.FORMAT_RGB24, W, H)
c = cairo.Context(surf)
c.set_antialias(cairo.ANTIALIAS_BEST)


def font(size, bold=False, serif=True, italic=False):
    c.select_font_face("Crimson Text" if serif else "Fira Sans",
                       cairo.FONT_SLANT_ITALIC if italic else cairo.FONT_SLANT_NORMAL,
                       cairo.FONT_WEIGHT_BOLD if bold else cairo.FONT_WEIGHT_NORMAL)
    c.set_font_size(size)


def text(s, x, y, size, col=INK, bold=False, serif=True, align="left", italic=False, halo=None, angle=0):
    font(size, bold, serif, italic)
    e = c.text_extents(s)
    dx = {"left": 0, "center": -e.width / 2 - e.x_bearing, "right": -e.width - e.x_bearing}[align]
    c.save()
    c.translate(x, y)
    c.rotate(angle)
    c.move_to(dx, 0)
    c.text_path(s)
    if halo:
        c.set_source_rgba(*halo, 0.9)
        c.set_line_width(size * 0.22)
        c.set_line_join(cairo.LINE_JOIN_ROUND)
        c.stroke_preserve()
    c.set_source_rgb(*col)
    c.fill()
    c.restore()
    return e.width


def P(lat, lon):
    return proj(lat, lon)


def path_geom(g):
    polys = [g] if g.geom_type == "Polygon" else list(getattr(g, "geoms", []))
    for p in polys:
        if p.geom_type != "Polygon":
            continue
        for ring in [p.exterior] + list(p.interiors):
            pts = [P(la, lo) for lo, la in ring.coords]
            c.move_to(*pts[0])
            for q in pts[1:]:
                c.line_to(*q)
            c.close_path()


def poly_fill(g, col, alpha=1.0):
    path_geom(g)
    c.set_source_rgba(*col, alpha)
    c.fill()


def line_geo(coords, col, width, dash=None, alpha=1.0):
    pts = [P(la, lo) for la, lo in coords]
    c.move_to(*pts[0])
    for q in pts[1:]:
        c.line_to(*q)
    c.set_source_rgba(*col, alpha)
    c.set_line_width(width)
    c.set_line_cap(cairo.LINE_CAP_ROUND)
    c.set_line_join(cairo.LINE_JOIN_ROUND)
    c.set_dash(dash or [])
    c.stroke()
    c.set_dash([])


# ------------------------------------------------------------------ background
c.set_source_rgb(*PARCH)
c.paint()
c.rectangle(0, 0, MAP_W, H)
c.set_source_rgb(*SEA)
c.fill()
# subtle sea lines
c.set_source_rgba(1, 1, 1, 0.18)
c.set_line_width(2)
for y in range(40, H, 46):
    c.move_to(0, y)
    c.line_to(MAP_W, y)
    c.stroke()

win = box(LON0 - 0.3, LAT0 - 0.3, LON1 + 0.3, LAT1 + 0.3)
countries = {}
for f in json.load(open(os.path.join(GEO, "ne_10m_admin_0_countries.geojson")))["features"]:
    a3 = f["properties"]["ADM0_A3"]
    g = shape(f["geometry"])
    if g.intersects(win):
        countries[a3] = g.intersection(win)

c.save()
c.rectangle(0, 0, MAP_W, H)
c.clip()
fills = {"LBN": LEB, "ISR": ISR, "SYR": SYR, "PSX": OTHER, "JOR": OTHER}
for a3, g in countries.items():
    poly_fill(g, fills.get(a3, OTHER))

# Golan Heights (approximate outline of the area held by Israel since 1967)
golan = Polygon([(35.63, 32.70), (35.75, 32.70), (35.86, 32.75), (35.89, 33.00), (35.85, 33.20), (35.82, 33.31),
                 (35.76, 33.33), (35.69, 33.25), (35.64, 33.24), (35.63, 33.05), (35.645, 32.88)])
golan = golan.intersection(countries["ISR"])
c.save()
path_geom(golan)
c.clip()
c.set_source_rgba(*SYR, 1)
c.paint()
c.set_source_rgba(*ICOL, 0.35)
c.set_line_width(3)
for k in range(-H, W, 22):
    c.move_to(k, 0)
    c.line_to(k + H, H)
c.stroke()
c.restore()

# Haddad enclave: a strip of south Lebanon along the border held by Israel's ally before June 1982
isr_border = countries["LBN"].boundary.intersection(countries["ISR"].buffer(0.01))
enclave = countries["LBN"].intersection(isr_border.buffer(0.075)).intersection(box(35.42, 32.9, 35.75, 33.45))
c.save()
path_geom(enclave)
c.clip()
c.set_source_rgba(*ICOL, 0.30)
c.set_line_width(3)
for k in range(-H, W, 18):
    c.move_to(k, H)
    c.line_to(k + H, 0)
c.stroke()
c.restore()

# coast and borders
for a3, g in countries.items():
    path_geom(g)
    c.set_source_rgb(*INK)
    c.set_line_width(3)
    c.stroke()
path_geom(countries["LBN"])
c.set_source_rgb(*LCOL)
c.set_line_width(7)
c.stroke()
path_geom(golan)
c.set_source_rgb(*ICOL)
c.set_line_width(4)
c.set_dash([16, 10])
c.stroke()
c.set_dash([])

# relief: Mount Lebanon and Anti-Lebanon ridges, the Golan escarpment
def ridge(a, b, n, size):
    for i in range(n):
        t = i / (n - 1)
        la, lo = a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t
        for j in (-1, 0, 1):
            x, y = P(la + j * 0.03, lo + j * 0.05)
            x += (i * 37 % 23) - 11
            c.move_to(x - size, y + size * 0.5)
            c.line_to(x, y - size * 0.6)
            c.line_to(x + size, y + size * 0.5)
    c.set_source_rgba(0.40, 0.30, 0.18, 0.55)
    c.set_line_width(3)
    c.stroke()

ridge((34.40, 36.07), (33.60, 35.63), 22, 16)
ridge((34.35, 36.55), (33.45, 35.93), 20, 16)
ridge((33.42, 35.86), (33.30, 35.80), 4, 20)

# water
for f in json.load(open(os.path.join(GEO, "ne_10m_lakes.geojson")))["features"]:
    g = shape(f["geometry"])
    if g.intersects(win):
        poly_fill(g, SEA)
        path_geom(g)
        c.set_source_rgb(*INK)
        c.set_line_width(2)
        c.stroke()
for f in json.load(open(os.path.join(GEO, "ne_10m_rivers_lake_centerlines.geojson")))["features"]:
    g = shape(f["geometry"])
    if g.intersects(win):
        for ln in ([g] if g.geom_type == "LineString" else g.geoms):
            line_geo([(la, lo) for lo, la in ln.coords], (0.30, 0.47, 0.62), 5)
LITANI = [(34.03, 36.17), (33.95, 36.05), (33.86, 35.96), (33.74, 35.86), (33.64, 35.77), (33.585, 35.715),
          (33.52, 35.665), (33.43, 35.62), (33.36, 35.565), (33.325, 35.505), (33.335, 35.40), (33.34, 35.30), (33.338, 35.244)]
line_geo(LITANI, (0.30, 0.47, 0.62), 6)
qx, qy = P(33.56, 35.70)
c.save(); c.translate(qx, qy); c.scale(1, 2.2); c.arc(0, 0, 14, 0, 2 * math.pi); c.restore()
c.set_source_rgb(*SEA); c.fill_preserve(); c.set_source_rgb(*INK); c.set_line_width(2); c.stroke()
line_geo([(33.64, 35.60), (33.61, 35.50), (33.59, 35.43), (33.585, 35.385)], (0.30, 0.47, 0.62), 4)   # Awali
line_geo([(33.46, 35.52), (33.48, 35.44), (33.50, 35.36)], (0.30, 0.47, 0.62), 4)                      # Zahrani
c.restore()

# ------------------------------------------------------------------ labels
def geo_label(s, lat, lon, size, col=INK, **kw):
    x, y = P(lat, lon)
    text(s, x, y, size, col, halo=kw.pop("halo", PARCH), **kw)

geo_label("LEBANON", 34.22, 35.92, 92, LCOL, bold=True, align="center")
geo_label("ISRAEL", 32.68, 35.22, 80, ICOL, bold=True, align="center")
geo_label("SYRIA", 33.98, 36.55, 80, (0.45, 0.33, 0.15), bold=True, align="center")
geo_label("Mediterranean Sea", 33.45, 34.95, 64, (0.18, 0.32, 0.45), italic=True, align="center", halo=SEA)
geo_label("Golan Heights", 33.16, 35.79, 34, ICOL, italic=True, align="center", bold=True)
geo_label("Israeli-held since 1967", 33.125, 35.79, 26, ICOL, italic=True, align="center")
geo_label("Haddad enclave", 33.19, 35.385, 28, ICOL, italic=True, align="center", bold=True)
geo_label("(Israel's ally, since 1978)", 33.165, 35.385, 22, ICOL, italic=True, align="center")
geo_label("UNIFIL", 33.215, 35.255, 28, (0.25, 0.42, 0.62), bold=True, align="center")
geo_label("Litani", 33.665, 35.79, 28, (0.20, 0.36, 0.52), italic=True, align="center", angle=-0.9)
geo_label("Awali", 33.632, 35.48, 24, (0.20, 0.36, 0.52), italic=True, align="center")
geo_label("Mount Lebanon", 34.08, 35.86, 34, (0.40, 0.30, 0.18), italic=True, align="center", angle=-0.95)
geo_label("Anti-Lebanon", 33.90, 36.34, 34, (0.40, 0.30, 0.18), italic=True, align="center", angle=-0.95)
geo_label("Chouf", 33.615, 35.665, 30, (0.40, 0.30, 0.18), italic=True, align="center")
geo_label("BEKAA", 33.93, 36.05, 40, (0.45, 0.33, 0.15), bold=True, align="center", angle=-0.95)
geo_label("Syrian forces since 1976", 33.71, 36.07, 24, (0.45, 0.33, 0.15), italic=True, align="center")
geo_label("Sea of Galilee", 32.83, 35.75, 26, (0.18, 0.32, 0.45), italic=True, align="center")
geo_label("Mt Hermon", 33.44, 35.93, 28, (0.40, 0.30, 0.18), italic=True, align="center")
geo_label("Damascus", 33.555, 36.29, 30, INK, align="center")
x, y = P(33.513, 36.29); c.arc(min(x, MAP_W - 30), y, 12, 0, 6.3); c.set_source_rgb(*INK); c.fill()
for s, la, lo in [("Tripoli", 34.43, 35.84), ("Baalbek", 34.006, 36.21), ("Zahle", 33.85, 35.90), ("Jounieh", 33.98, 35.62), ("Byblos", 34.12, 35.65), ("Nazareth", 32.70, 35.30)]:
    x, y = P(la, lo)
    c.arc(x, y, 8, 0, 6.3); c.set_source_rgb(*INK); c.fill()
    text(s, x + 14, y + 8, 26, INK, halo=PARCH)

# ------------------------------------------------------------------ fronts
coords = {"fronts": {}, "tracks": {}, "factions": {}, "eras": [], "board": [W, H]}
FCOL = {"COAST": (0.55, 0.16, 0.10), "MOUNT": (0.45, 0.25, 0.08), "BEKAA": (0.35, 0.22, 0.40)}
LABEL = {  # name: (side, dy)
    "Khalde": (-1, 4), "Damour": (-1, 4), "Sidon": (-1, 4), "Tyre": (-1, 4), "Naqoura": (-1, 4), "Nahariya": (-1, 4),
    "Acre": (-1, 4), "HAIFA": (-1, 4), "Aley": (1, -16), "Beiteddine": (1, 4), "Jezzine": (-1, 4), "Nabatieh": (-1, 4),
    "Beaufort": (-1, 4), "Marjayoun": (1, 12), "Metula": (1, 4), "SAFED": (-1, 30), "Sofar": (1, -30), "Chtaura": (1, 4),
    "Joub Jannine": (1, 4), "Rashaya": (1, 4), "Hasbaya": (1, -14), "Majdal Shams": (1, 4), "Katzrin": (1, 4), "TIBERIAS": (1, 30),
}
for fr in FRONTS:
    pts = [P(la, lo) for _, la, lo, _ in fr["spaces"]]
    col = FCOL[fr["id"]]
    c.move_to(*pts[0])
    for q in pts[1:]:
        c.line_to(*q)
    c.set_source_rgb(*INK); c.set_line_width(20); c.set_line_cap(cairo.LINE_CAP_ROUND); c.set_line_join(cairo.LINE_JOIN_ROUND); c.stroke_preserve()
    c.set_source_rgb(*col); c.set_line_width(12); c.stroke()
    coords["fronts"][fr["id"]] = []
for fr in FRONTS:
    pts = [P(la, lo) for _, la, lo, _ in fr["spaces"]]
    for i, (name, la, lo, fl) in enumerate(fr["spaces"]):
        x, y = pts[i]
        coords["fronts"][fr["id"]].append([x / W, y / H])
        if i == 0:
            continue
        cap = "cap" in fl
        r = 40 if cap else 28
        if cap:
            c.rectangle(x - r, y - r, 2 * r, 2 * r)
            c.set_source_rgb(*ICOL)
        else:
            c.arc(x, y, r, 0, 2 * math.pi)
            c.set_source_rgb(0.98, 0.96, 0.90)
        c.fill_preserve()
        c.set_source_rgb(*INK); c.set_line_width(5); c.stroke()
        if "gold" in fl:
            c.arc(x, y, r + 14, 0, 2 * math.pi); c.set_source_rgb(0.85, 0.65, 0.1); c.set_line_width(7); c.stroke()
        if "start" in fl:
            c.arc(x, y, r + 10, 0, 2 * math.pi); c.set_source_rgb(*RED); c.set_line_width(5); c.set_dash([10, 7]); c.stroke(); c.set_dash([])
        text(str(i), x, y + 11, 34 if cap else 30, (1, 1, 1) if cap else INK, bold=True, serif=False, align="center")
        side, dy = LABEL.get(name, (1, 4))
        lx = x + side * (r + 16)
        al = "left" if side > 0 else "right"
        text(name.title() if cap else name, lx, y + dy, 36 if cap else (26 if name == "Marjayoun" else 30), INK, bold=cap, align=al, halo=PARCH)
        tags = []
        if "city" in fl or cap: tags.append("City")
        if "mtn" in fl: tags.append("Mtn")
        if "gold" in fl: tags.append("Border strip")
        if "start" in fl: tags.append("Start")
        if tags:
            text(", ".join(tags), lx, y + dy + 28, 22, (0.35, 0.28, 0.2), italic=True, align=al, halo=PARCH)
# Beirut, the capital all three roads lead to
bx, by = P(*BEIRUT_LL)
c.rectangle(bx - 62, by - 62, 124, 124); c.set_source_rgb(*LCOL); c.fill_preserve()
c.set_source_rgb(*INK); c.set_line_width(7); c.stroke()
text("0", bx, by + 16, 46, (1, 1, 1), bold=True, serif=False, align="center")
text("BEIRUT", bx - 80, by + 2, 56, LCOL, bold=True, align="right", halo=PARCH)
text("If an Israeli army enters, Lebanon falls", bx - 80, by + 40, 24, INK, italic=True, align="right", halo=PARCH)
# road names
for fid, la, lo, al in [("COAST", 33.64, 35.20, "right"), ("MOUNT", 33.505, 35.605, "left"), ("BEKAA", 33.745, 35.875, "left")]:
    x, y = P(la, lo)
    fr = [f for f in FRONTS if f["id"] == fid][0]
    text(fr["name"].upper(), x, y, 34, FCOL[fid], bold=True, serif=False, align=al, halo=PARCH)

# legend box
lx, ly = 1700, 2110
c.rectangle(lx, ly, 1080, 520); c.set_source_rgba(0.98, 0.96, 0.90, 0.93); c.fill_preserve(); c.set_source_rgb(*INK); c.set_line_width(4); c.stroke()
text("HOW TO READ THE ROADS", lx + 24, ly + 50, 34, INK, bold=True, serif=False)
rows = ["Each road holds one Israeli army marker. Israel moves it",
        "towards Beirut; your offensives push it back.",
        "Red dashed ring: where each army starts (6 June 1982).",
        "Gold ring: the border strip. At the end, every army must be",
        "here or further back for a minor victory.",
        "Push an army back past its Israeli city (8) to take that city.",
        "Mtn: an Israeli advance into it stalls on a die roll of 1."]
for i, row in enumerate(rows):
    text(row, lx + 24, ly + 105 + i * 56, 27, INK, serif=False)

# title cartouche
c.rectangle(40, 40, 1000, 250); c.set_source_rgba(0.98, 0.96, 0.90, 0.95); c.fill_preserve(); c.set_source_rgb(*INK); c.set_line_width(5); c.stroke()
text(TITLE.upper(), 540, 140, 84, LCOL, bold=True, align="center")
text(SUBTITLE, 540, 205, 38, INK, italic=True, align="center")
text("A solitaire game for Tabletop Simulator", 540, 255, 26, (0.35, 0.28, 0.2), align="center", serif=False)

k = MAP_W / ((LON1 - LON0) * math.cos(math.radians(33.5)))
px20 = 20 / 111.0 * k
sx, sy = 1100, H - 80
c.rectangle(sx, sy, px20, 16); c.set_source_rgb(*INK); c.fill()
text("20 km", sx + px20 / 2, sy - 12, 28, INK, align="center", halo=SEA)

# ------------------------------------------------------------------ right column
X0 = MAP_W + 30
colw = W - X0 - 30
c.rectangle(MAP_W, 0, W - MAP_W, H); c.set_source_rgb(*PARCH); c.fill()
c.move_to(MAP_W, 0); c.line_to(MAP_W, H); c.set_source_rgb(*INK); c.set_line_width(8); c.stroke()
y = 40

def track(tid, label, lo, hi, store, colour, sub=None):
    global y
    n = hi - lo + 1
    bw = min(104, (colw - 10) / n)
    text(label, X0, y + 34, 34, INK, bold=True, serif=False)
    if sub:
        text(sub, X0 + colw, y + 34, 22, (0.35, 0.28, 0.2), italic=True, align="right")
    y += 48
    slots = []
    for i in range(n):
        bx_, by_ = X0 + i * bw, y
        c.rectangle(bx_ + 3, by_ + 3, bw - 6, bw * 0.8 - 6)
        c.set_source_rgba(*colour, 0.15 + 0.55 * (i / max(1, n - 1))); c.fill_preserve()
        c.set_source_rgb(*INK); c.set_line_width(3); c.stroke()
        text(str(lo + i), bx_ + bw / 2, by_ + bw * 0.4 + 12, 32, INK, bold=True, serif=False, align="center")
        slots.append([(bx_ + bw / 2) / W, (by_ + bw * 0.4) / H])
    store[tid] = slots
    y += bw * 0.8 + 20

SUB = {"LMOR": "0 = the state collapses", "DEP": "10 = Syrian protectorate", "US": "4+ = Beirut protected",
       "RESV": "0 = Israel withdraws", "RES": "+1 per level to offensives", "FUND": "pays the army each card"}
for tid, label, lo, hi in TRACKS:
    track(tid, label, lo, hi, coords["tracks"], {"LMOR": LCOL, "FUND": (0.55, 0.45, 0.1), "DEP": (0.45, 0.33, 0.15),
                                                 "US": (0.6, 0.15, 0.15), "RESV": ICOL, "RES": (0.5, 0.1, 0.1)}[tid], SUB.get(tid))
text("FACTION UNREST (5 = revolt)", X0, y + 36, 38, RED, bold=True, serif=False); y += 50
for tid, label in FACTIONS:
    track(tid, label, 0, 5, coords["factions"], RED)
text("ERA", X0, y + 36, 38, RED, bold=True, serif=False); y += 52
ew = colw / 3
for i, (num, name, dates) in enumerate(ERAS):
    bx_ = X0 + i * ew
    c.rectangle(bx_ + 4, y, ew - 8, 170); c.set_source_rgb(*((0.93, 0.80, 0.70), (0.86, 0.86, 0.76), (0.80, 0.86, 0.78))[i]); c.fill_preserve()
    c.set_source_rgb(*INK); c.set_line_width(3); c.stroke()
    text(num, bx_ + ew / 2, y + 50, 44, INK, bold=True, align="center")
    text(name, bx_ + ew / 2, y + 92, 28, INK, bold=True, serif=False, align="center")
    text(dates, bx_ + ew / 2, y + 126, 22, INK, italic=True, align="center")
    coords["eras"].append([(bx_ + ew / 2) / W, (y + 150) / H])
y += 190
text("Draw a card, roll Israeli initiative, spend the card's actions.", X0, y + 20, 24, INK, italic=True)
print("right column used to y =", y)

surf.write_to_png("/tmp/board.png")
from PIL import Image
Image.open("/tmp/board.png").convert("RGB").save(os.path.join(OUT, "LB_board_v2.jpg"), quality=88)
json.dump(coords, open(COORDS, "w"), indent=1)

# ------------------------------------------------------------------ markers
def token(fn, draw, size=256):
    s = cairo.ImageSurface(cairo.FORMAT_ARGB32, size, size)
    g = cairo.Context(s)
    draw(g, size)
    s.write_to_png(os.path.join(OUT, fn))

def label_in(g, n, label, col, scale):
    g.select_font_face("Fira Sans", cairo.FONT_SLANT_NORMAL, cairo.FONT_WEIGHT_BOLD)
    g.set_font_size(n * scale)
    e = g.text_extents(label); g.move_to(n / 2 - e.width / 2 - e.x_bearing, n / 2 + e.height / 2); g.set_source_rgb(*col); g.show_text(label)

def army(short):
    def d(g, n):
        m = 8
        g.rectangle(m, m + n * 0.12, n - 2 * m, n * 0.76 - 2 * m); g.set_source_rgb(*ICOL); g.fill_preserve()
        g.set_source_rgb(0.98, 0.96, 0.9); g.set_line_width(10); g.stroke()
        # NATO-style unit box with a cross (infantry) and an oval (armour)
        g.move_to(m + 16, m + n * 0.12 + 16); g.line_to(n - m - 16, n * 0.88 - m - 16)
        g.move_to(n - m - 16, m + n * 0.12 + 16); g.line_to(m + 16, n * 0.88 - m - 16)
        g.set_source_rgba(1, 1, 1, 0.35); g.set_line_width(6); g.stroke()
        label_in(g, n, short, (1, 1, 1), 0.2)
    return d

for fr in FRONTS:
    token("LB_army_%s.png" % fr["id"], army("IDF " + fr["short"][:5].upper() if len(fr["short"]) <= 5 else "IDF " + fr["short"][:3].upper()))

def disc(col, label):
    def d(g, n):
        g.arc(n / 2, n / 2, n / 2 - 6, 0, 2 * math.pi); g.set_source_rgb(*col); g.fill_preserve()
        g.set_source_rgb(0.98, 0.96, 0.9); g.set_line_width(8); g.stroke()
        label_in(g, n, label, (1, 1, 1), 0.30 if len(label) <= 3 else 0.22)
    return d

MARK = {"LMOR": (LCOL, "MOR"), "FUND": ((0.55, 0.45, 0.1), "£"), "DEP": ((0.45, 0.33, 0.15), "SYR"),
        "US": ((0.6, 0.15, 0.15), "US"), "RESV": (ICOL, "RESV"), "RES": ((0.5, 0.1, 0.1), "RES"), "ERA": (RED, "NOW")}
for k_, (col, lab) in MARK.items():
    token("LB_m_%s.png" % k_, disc(col, lab), 192)
for k_, _ in FACTIONS:
    token("LB_m_%s.png" % k_, disc(RED, k_[:4]), 192)
print("done")
