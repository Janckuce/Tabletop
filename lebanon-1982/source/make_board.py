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
geo_label("Chouf", 33.66, 35.63, 30, (0.40, 0.30, 0.18), italic=True, align="center")
geo_label("BEKAA", 33.93, 36.05, 40, (0.45, 0.33, 0.15), bold=True, align="center", angle=-0.95)
geo_label("Syrian forces since 1976", 33.71, 36.07, 24, (0.45, 0.33, 0.15), italic=True, align="center")
geo_label("Sea of Galilee", 32.83, 35.75, 26, (0.18, 0.32, 0.45), italic=True, align="center")
geo_label("Mt Hermon", 33.44, 35.93, 28, (0.40, 0.30, 0.18), italic=True, align="center")
geo_label("Damascus", 33.555, 36.29, 30, INK, align="center")
x, y = P(33.513, 36.29); c.arc(min(x, MAP_W - 30), y, 12, 0, 6.3); c.set_source_rgb(*INK); c.fill()
for s, la, lo in [("Tripoli", 34.43, 35.84), ("Baalbek", 34.006, 36.21), ("Zahle", 33.85, 35.90), ("Baabda", 33.833, 35.545),
                  ("Jounieh", 33.98, 35.62), ("Byblos", 34.12, 35.65), ("Nazareth", 32.70, 35.30)]:
    x, y = P(la, lo)
    c.arc(x, y, 8, 0, 6.3); c.set_source_rgb(*INK); c.fill()
    text(s, x + 14, y + 8, 26, INK, halo=PARCH)

# ------------------------------------------------------------------ fronts
coords = {"fronts": {}, "tracks": {}, "patrons": {}, "factions": {}, "turns": [], "board": [W, H]}
FCOL = {"COAST": (0.55, 0.16, 0.10), "MOUNT": (0.45, 0.25, 0.08), "BEKAA": (0.35, 0.22, 0.40)}
for fr in FRONTS:
    pts = [P(la, lo) for _, la, lo, _ in fr["spaces"]]
    col = FCOL[fr["id"]]
    c.move_to(*pts[0])
    for q in pts[1:]:
        c.line_to(*q)
    c.set_source_rgb(*INK); c.set_line_width(20); c.set_line_cap(cairo.LINE_CAP_ROUND); c.set_line_join(cairo.LINE_JOIN_ROUND); c.stroke_preserve()
    c.set_source_rgb(*col); c.set_line_width(12); c.stroke()
    coords["fronts"][fr["id"]] = []
    for i, (name, la, lo, fl) in enumerate(fr["spaces"]):
        x, y = pts[i]
        cap = "cap" in fl
        lebside = i < fr["border"]
        r = 40 if cap else 28
        if cap:
            c.rectangle(x - r, y - r, 2 * r, 2 * r)
        else:
            c.arc(x, y, r, 0, 2 * math.pi)
        c.set_source_rgb(*(LCOL if lebside else ICOL) if cap else (0.98, 0.96, 0.90)); c.fill_preserve()
        c.set_source_rgb(*INK); c.set_line_width(5); c.stroke()
        if "border" in fl:
            c.arc(x, y, r + 10, 0, 2 * math.pi); c.set_source_rgb(*RED); c.set_line_width(5); c.set_dash([10, 7]); c.stroke(); c.set_dash([])
        if i == fr["sz"]:
            c.arc(x, y, r + 18, 0, 2 * math.pi); c.set_source_rgb(0.85, 0.65, 0.1); c.set_line_width(5); c.stroke()
        num = str(i)
        text(num, x, y + 10, 30 if not cap else 34, (1, 1, 1) if cap else INK, bold=True, serif=False, align="center")
        tags = []
        if "city" in fl: tags.append("City")
        if "mtn" in fl: tags.append("Mtn")
        if "key" in fl: tags.append("Key")
        # label placement: put labels away from crowded neighbours
        side = {"COAST": -1, "MOUNT": 1, "BEKAA": 1}[fr["id"]]
        if name in ("Beaufort", "Hula Valley", "Hasbaya", "Katzrin", "Banias", "Kiryat Shmona", "TIBERIAS", "Nabatieh", "Marjayoun"):
            side = {"Beaufort": -1, "Hula Valley": 1, "Hasbaya": 1, "Katzrin": 1, "Banias": -1, "Kiryat Shmona": -1,
                    "TIBERIAS": -1, "Nabatieh": -1, "Marjayoun": 1}[name]
        if name == "SAFED": side = -1
        lx = x + side * (r + 16)
        al = "left" if side > 0 else "right"
        ly = y + 4
        if name in ("Banias",): ly = y + 40
        if name in ("Hasbaya",): ly = y - 14
        if name in ("SAFED",): ly = y + 30
        if name in ("Marjayoun",): ly = y + 12; lx = x + r + 6; al = "left"
        if name in ("Metula",): ly = y + 4; lx = x + r + 22; al = "left"
        text(name.title() if cap else name, lx, ly, 36 if cap else (26 if name == "Marjayoun" else 30), INK, bold=cap, align=al, halo=PARCH)
        if tags:
            text(" ".join(tags), lx, ly + 28, 22, (0.35, 0.28, 0.2), italic=True, align=al, halo=PARCH)
        coords["fronts"][fr["id"]].append([x / W, y / H])
    # front name banner near the Lebanese end
    x, y = pts[0]
    off = {"COAST": (-30, -95), "MOUNT": (-30, -170), "BEKAA": (30, -80)}[fr["id"]]
    text(fr["name"].upper() + " FRONT", x + off[0], y + off[1], 40, col, bold=True, serif=False,
         align="right" if fr["id"] == "COAST" else "left", halo=PARCH)

# legend box (sea, lower left)
lx, ly = 1700, 2110
c.rectangle(lx, ly, 1080, 520); c.set_source_rgba(0.98, 0.96, 0.90, 0.93); c.fill_preserve(); c.set_source_rgb(*INK); c.set_line_width(4); c.stroke()
text("HOW TO READ THE FRONTS", lx + 24, ly + 50, 34, INK, bold=True, serif=False)
rows = [("Each front is a tug of war. The marker sits on the contested space.", None),
        ("Lebanon holds the spaces below it, Israel the spaces above it.", None),
        ("Square = end space. Taking it = the defender's heartland falls.", None),
        ("Red dashed ring = the international border (1967 line on the Golan).", None),
        ("Gold ring = deepest line that still counts as a stalemate.", None),
        ("City: owner's defender +1 (Beirut +2).  Mtn: either defender +1.", None),
        ("Key: Lebanon loses 1 Morale when Israel takes it, gains 1 back.", None)]
for i, (s, _) in enumerate(rows):
    text(s, lx + 24, ly + 105 + i * 56, 27, INK, serif=False)

# title cartouche (sea, upper left)
c.rectangle(40, 40, 1000, 250); c.set_source_rgba(0.98, 0.96, 0.90, 0.95); c.fill_preserve(); c.set_source_rgb(*INK); c.set_line_width(5); c.stroke()
text(TITLE.upper(), 540, 140, 84, LCOL, bold=True, align="center")
text(SUBTITLE, 540, 205, 38, INK, italic=True, align="center")
text("An original tabletop game for Tabletop Simulator", 540, 255, 26, (0.35, 0.28, 0.2), align="center", serif=False)

# scale bar
k = MAP_W / ((LON1 - LON0) * math.cos(math.radians(33.5)))
px20 = 20 / 111.0 * k
sx, sy = 1100, H - 80
c.rectangle(sx, sy, px20, 16); c.set_source_rgb(*INK); c.fill()
text("20 km", sx + px20 / 2, sy - 12, 28, INK, align="center", halo=SEA)

# ------------------------------------------------------------------ right column: tracks
X0 = MAP_W + 30
colw = W - X0 - 30
c.rectangle(MAP_W, 0, W - MAP_W, H); c.set_source_rgb(*PARCH); c.fill()
c.move_to(MAP_W, 0); c.line_to(MAP_W, H); c.set_source_rgb(*INK); c.set_line_width(8); c.stroke()

y = 40
def track(tid, label, lo, hi, store, colour):
    global y
    n = hi - lo + 1
    per_row = n if n <= 11 else 8
    rows = math.ceil(n / per_row)
    bw = min(100, (colw - 10) / per_row)
    text(label, X0, y + 34, 34, INK, bold=True, serif=False)
    y += 50
    slots = []
    for i in range(n):
        r_, k_ = divmod(i, per_row)
        bx, by = X0 + k_ * bw, y + r_ * (bw * 0.82)
        c.rectangle(bx + 3, by + 3, bw - 6, bw * 0.82 - 6)
        c.set_source_rgba(*colour, 0.18 + 0.5 * (i / max(1, n - 1))); c.fill_preserve()
        c.set_source_rgb(*INK); c.set_line_width(3); c.stroke()
        text(str(lo + i), bx + bw / 2, by + bw * 0.41 + 12, 32, INK, bold=True, serif=False, align="center")
        slots.append([(bx + bw / 2) / W, (by + bw * 0.41) / H])
    store[tid] = slots
    y += rows * bw * 0.82 + 22

for tid, label, lo, hi in TRACKS:
    track(tid, label, lo, hi, coords["tracks"], {"LMOR": LCOL, "STAB": LCOL, "FUND": (0.55, 0.45, 0.1),
                                                 "IMOR": ICOL, "AIR": ICOL, "US": (0.6, 0.15, 0.15)}[tid])
text("PATRONS", X0, y + 36, 38, RED, bold=True, serif=False); y += 50
for tid, label, lo, hi in PATRONS:
    track(tid, label, lo, hi, coords["patrons"], (0.45, 0.33, 0.15))
text("FACTIONS (loyalty to the coalition)", X0, y + 36, 38, RED, bold=True, serif=False); y += 50
for tid, label in FACTIONS:
    track(tid, label, 0, 3, coords["factions"], LCOL)

# turn calendar
text("CALENDAR", X0, y + 36, 38, RED, bold=True, serif=False); y += 52
per_row = 12
bw = colw / per_row
for i, d in enumerate(TURNS):
    r_, k_ = divmod(i, per_row)
    bx, by = X0 + k_ * bw, y + r_ * 78
    c.rectangle(bx + 2, by + 2, bw - 4, 74)
    c.set_source_rgb(*((0.93, 0.80, 0.70) if i < PHASE2_TURN - 1 else (0.80, 0.86, 0.78))); c.fill_preserve()
    c.set_source_rgb(*INK); c.set_line_width(2); c.stroke()
    text(str(i + 1), bx + bw / 2, by + 30, 26, INK, bold=True, serif=False, align="center")
    short = d.replace(" 1982", "").replace(" 1983", "").replace(" 1984", "").replace(" 1985", "")
    yr = "'" + d[-2:]
    text(short if len(short) < 8 else short[:7], bx + bw / 2, by + 52, 16, INK, serif=False, align="center")
    text(yr, bx + bw / 2, by + 70, 15, INK, serif=False, align="center")
    coords["turns"].append([(bx + bw / 2) / W, (by + 38) / H])
y += math.ceil(len(TURNS) / per_row) * 78 + 10
text("Weekly turns to Sep 1982, then two-month turns.", X0, y + 26, 24, INK, italic=True)
print("right column used to y =", y)

surf.write_to_png("/tmp/board.png")
from PIL import Image
Image.open("/tmp/board.png").convert("RGB").save(os.path.join(OUT, "LB_board.jpg"), quality=88)
json.dump(coords, open(COORDS, "w"), indent=1)

# ------------------------------------------------------------------ markers
def token(fn, draw, size=256):
    s = cairo.ImageSurface(cairo.FORMAT_ARGB32, size, size)
    g = cairo.Context(s)
    draw(g, size)
    s.write_to_png(os.path.join(OUT, fn))

def front_marker(g, n, label):
    r = n / 2 - 6
    g.arc(n / 2, n / 2, r, math.pi / 2, 3 * math.pi / 2); g.set_source_rgb(*LCOL); g.fill()
    g.arc(n / 2, n / 2, r, -math.pi / 2, math.pi / 2); g.set_source_rgb(*ICOL); g.fill()
    g.arc(n / 2, n / 2, r, 0, 2 * math.pi); g.set_source_rgb(0.98, 0.96, 0.9); g.set_line_width(10); g.stroke()
    g.arc(n / 2, n / 2, r * 0.55, 0, 2 * math.pi); g.set_source_rgb(0.98, 0.96, 0.9); g.fill()
    g.select_font_face("Fira Sans", cairo.FONT_SLANT_NORMAL, cairo.FONT_WEIGHT_BOLD); g.set_font_size(n * 0.17)
    e = g.text_extents(label); g.move_to(n / 2 - e.width / 2 - e.x_bearing, n / 2 + e.height / 2); g.set_source_rgb(*INK); g.show_text(label)

for fr in FRONTS:
    token("LB_front_%s.png" % fr["id"], lambda g, n, l=fr["short"].upper()[:5]: front_marker(g, n, l))

def disc(col, label):
    def d(g, n):
        g.arc(n / 2, n / 2, n / 2 - 6, 0, 2 * math.pi); g.set_source_rgb(*col); g.fill_preserve()
        g.set_source_rgb(0.98, 0.96, 0.9); g.set_line_width(8); g.stroke()
        g.select_font_face("Fira Sans", cairo.FONT_SLANT_NORMAL, cairo.FONT_WEIGHT_BOLD)
        g.set_font_size(n * (0.30 if len(label) <= 3 else 0.22))
        e = g.text_extents(label); g.move_to(n / 2 - e.width / 2 - e.x_bearing, n / 2 + e.height / 2); g.set_source_rgb(1, 1, 1); g.show_text(label)
    return d

MARK = {"LMOR": (LCOL, "MOR"), "STAB": (LCOL, "STAB"), "FUND": ((0.55, 0.45, 0.1), "£"), "IMOR": (ICOL, "MOR"),
        "AIR": (ICOL, "AIR"), "US": ((0.6, 0.15, 0.15), "US"), "SYR": ((0.45, 0.33, 0.15), "SYR"),
        "PLO": ((0.2, 0.2, 0.2), "PLO"), "IRN": ((0.2, 0.45, 0.3), "IRN"), "RES": ((0.5, 0.1, 0.1), "RES"),
        "TURN": (RED, "NOW"), "FORT": ((0.35, 0.30, 0.25), "+1")}
for k_, (col, lab) in MARK.items():
    token("LB_m_%s.png" % k_, disc(col, lab), 192)
for k_, _ in FACTIONS:
    token("LB_m_%s.png" % k_, disc(LCOL, k_[:4]), 192)
print("done")
