"""Room floor tiles for SCP: Site-19 Lockdown. All shapes are drawn procedurally (original art)."""
import math, random, os
from PIL import Image, ImageDraw, ImageFont, ImageFilter

OUT = "/home/claude/scp/art/out/rooms"
os.makedirs(OUT, exist_ok=True)
S = 2                    # supersample
W = 512 * S
FB = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
FC = "/usr/share/fonts/truetype/dejavu/DejaVuSansCondensed-Bold.ttf"
FM = "/usr/share/fonts/truetype/dejavu/DejaVuSansMono-Bold.ttf"

ZONES = {
    "EZ":  {"name": "ENTRANCE ZONE",          "col": (58, 104, 165), "wash": (40, 70, 120)},
    "LCZ": {"name": "LIGHT CONTAINMENT ZONE", "col": (196, 170, 70), "wash": (110, 100, 60)},
    "HCZ": {"name": "HEAVY CONTAINMENT ZONE", "col": (190, 45, 38),  "wash": (120, 30, 28)},
}
CLR = {1: (180, 180, 186), 2: (76, 199, 90), 3: (242, 204, 51), 4: (255, 128, 25), 5: (230, 38, 38)}

ROOMS = [
    ("gateA", "GATE A", "EZ", 1, "gate"), ("admin", "ADMIN OFFICES", "EZ", 1, "office"),
    ("hall", "ENTRANCE HALL", "EZ", 1, "emblem"), ("seccom", "SECURITY COMMAND", "EZ", 2, "shield"),
    ("gateB", "GATE B", "EZ", 1, "gate"),
    ("classd", "CLASS-D CELLS", "LCZ", 1, "cell"), ("c173", "SCP-173 CHAMBER", "LCZ", 2, "chamber:173"),
    ("lczcp", "LCZ CHECKPOINT", "LCZ", 2, "barrier"), ("armory", "ARMORY", "LCZ", 3, "crosshair"),
    ("c999", "SCP-999 CHAMBER", "LCZ", 2, "chamber:999"),
    ("medbay", "MEDICAL BAY", "LCZ", 1, "cross"), ("lab", "RESEARCH LAB", "LCZ", 2, "flask"),
    ("hczcp", "HCZ CHECKPOINT", "HCZ", 3, "barrier"), ("c939", "SCP-939 PEN", "HCZ", 3, "chamber:939"),
    ("server", "SERVER ROOM", "HCZ", 4, "server"),
    ("c049", "SCP-049 CHAMBER", "HCZ", 3, "chamber:049"), ("c096", "SCP-096 CELL", "HCZ", 3, "chamber:096"),
    ("silo", "ALPHA WARHEAD SILO", "HCZ", 5, "trefoil"), ("c106", "SCP-106 CHAMBER", "HCZ", 4, "chamber:106"),
    ("c682", "SCP-682 CHAMBER", "HCZ", 4, "chamber:682"),
]

def font(path, size): return ImageFont.truetype(path, size * S)

def steel(seed, wash, dark=1.0):
    rnd = random.Random(seed)
    im = Image.new("RGB", (W, W), (28, 31, 36))
    d = ImageDraw.Draw(im)
    # base gradient
    for y in range(W):
        t = y / W
        c = tuple(int((24 + 10 * (1 - t)) * dark + wash[i] * 0.12) for i in range(3))
        d.line([(0, y), (W, y)], fill=c)
    # floor panels
    n = 4
    p = W // n
    for i in range(n):
        for j in range(n):
            x0, y0 = i * p, j * p
            shade = rnd.randint(-6, 6)
            d.rectangle([x0 + 4 * S, y0 + 4 * S, x0 + p - 4 * S, y0 + p - 4 * S],
                        fill=tuple(max(0, int((32 + shade) * dark + wash[k] * 0.14)) for k in range(3)))
            d.line([(x0 + 4 * S, y0 + 4 * S), (x0 + p - 4 * S, y0 + 4 * S)], fill=(62, 66, 74), width=S)
            d.line([(x0 + 4 * S, y0 + p - 4 * S), (x0 + p - 4 * S, y0 + p - 4 * S)], fill=(12, 13, 16), width=2 * S)
            for (rx, ry) in [(x0 + 12 * S, y0 + 12 * S), (x0 + p - 12 * S, y0 + 12 * S), (x0 + 12 * S, y0 + p - 12 * S), (x0 + p - 12 * S, y0 + p - 12 * S)]:
                d.ellipse([rx - 3 * S, ry - 3 * S, rx + 3 * S, ry + 3 * S], fill=(70, 74, 82))
                d.ellipse([rx - 1 * S, ry - 1 * S, rx + 2 * S, ry + 2 * S], fill=(18, 19, 22))
            # tread pattern on some panels
            if rnd.random() < 0.35:
                for k in range(10):
                    cx = x0 + rnd.randint(20, p // S - 20) * S
                    cy = y0 + rnd.randint(20, p // S - 20) * S
                    d.line([(cx, cy), (cx + 8 * S, cy - 8 * S)], fill=(46, 50, 56), width=2 * S)
    # grime
    g = Image.new("L", (W, W), 0)
    gd = ImageDraw.Draw(g)
    for _ in range(40):
        x, y, r = rnd.randint(0, W), rnd.randint(0, W), rnd.randint(20, 120) * S
        gd.ellipse([x - r, y - r, x + r, y + r], fill=rnd.randint(10, 35))
    g = g.filter(ImageFilter.GaussianBlur(30 * S))
    im = Image.composite(Image.new("RGB", (W, W), (5, 5, 6)), im, g)
    # speckle
    px = im.load()
    for _ in range(9000):
        x, y = rnd.randrange(W), rnd.randrange(W)
        v = rnd.randint(-18, 18)
        r_, g_, b_ = px[x, y]
        px[x, y] = (max(0, min(255, r_ + v)), max(0, min(255, g_ + v)), max(0, min(255, b_ + v)))
    return im

def hazard_band(d, col, w):
    # diagonal hazard stripes around the edge
    step = 26 * S
    for edge in range(4):
        for k in range(-W, 2 * W, step):
            if edge == 0: poly = [(k, 0), (k + step / 2, 0), (k + step / 2 + w, w), (k + w, w)]
            elif edge == 1: poly = [(k, W - w), (k + step / 2, W - w), (k + step / 2 + w, W), (k + w, W)]
            elif edge == 2: poly = [(0, k), (0, k + step / 2), (w, k + step / 2 + w), (w, k + w)]
            else: poly = [(W - w, k), (W - w, k + step / 2), (W, k + step / 2 + w), (W, k + w)]
            d.polygon(poly, fill=col)

def corner_brackets(d, col, inset, ln, wd):
    for (x, y, sx, sy) in [(inset, inset, 1, 1), (W - inset, inset, -1, 1), (inset, W - inset, 1, -1), (W - inset, W - inset, -1, -1)]:
        d.line([(x, y), (x + sx * ln, y)], fill=col, width=wd)
        d.line([(x, y), (x, y + sy * ln)], fill=col, width=wd)

# ---------- icons (drawn on an RGBA layer, centred at cx, cy, size r) ----------
def icon(kind, layer, cx, cy, r, col):
    d = ImageDraw.Draw(layer)
    lw = max(2, int(r * 0.09))
    if kind == "gate":
        d.rectangle([cx - r * 0.7, cy - r * 0.6, cx + r * 0.7, cy + r * 0.9], outline=col, width=lw)
        d.line([(cx, cy + r * 0.6), (cx, cy - r * 0.9)], fill=col, width=lw)
        d.polygon([(cx, cy - r * 1.15), (cx - r * 0.35, cy - r * 0.7), (cx + r * 0.35, cy - r * 0.7)], fill=col)
    elif kind == "office":
        d.rectangle([cx - r * 0.6, cy - r * 0.8, cx + r * 0.6, cy + r * 0.8], outline=col, width=lw)
        for k in range(5):
            y = cy - r * 0.5 + k * r * 0.25
            d.line([(cx - r * 0.4, y), (cx + r * (0.4 if k % 2 == 0 else 0.15), y)], fill=col, width=lw)
    elif kind == "emblem":
        d.ellipse([cx - r * 0.75, cy - r * 0.75, cx + r * 0.75, cy + r * 0.75], outline=col, width=lw)
        d.ellipse([cx - r * 0.3, cy - r * 0.3, cx + r * 0.3, cy + r * 0.3], outline=col, width=lw)
        for k in range(3):
            a = math.radians(90 + k * 120)
            ox, oy = cx + math.cos(a) * r * 1.15, cy - math.sin(a) * r * 1.15
            ix, iy = cx + math.cos(a) * r * 0.42, cy - math.sin(a) * r * 0.42
            d.line([(ox, oy), (ix, iy)], fill=col, width=lw)
    elif kind == "shield":
        pts = [(cx, cy - r), (cx + r * 0.8, cy - r * 0.65), (cx + r * 0.7, cy + r * 0.3), (cx, cy + r), (cx - r * 0.7, cy + r * 0.3), (cx - r * 0.8, cy - r * 0.65)]
        d.polygon(pts, outline=col, width=lw)
        d.line([(cx, cy - r * 0.6), (cx, cy + r * 0.6)], fill=col, width=lw)
        d.line([(cx - r * 0.45, cy - r * 0.1), (cx + r * 0.45, cy - r * 0.1)], fill=col, width=lw)
    elif kind == "cell":
        d.rectangle([cx - r * 0.8, cy - r * 0.8, cx + r * 0.8, cy + r * 0.8], outline=col, width=lw)
        for k in range(1, 5):
            x = cx - r * 0.8 + k * r * 0.32
            d.line([(x, cy - r * 0.8), (x, cy + r * 0.8)], fill=col, width=lw)
        d.line([(cx - r * 0.8, cy), (cx + r * 0.8, cy)], fill=col, width=lw)
    elif kind == "barrier":
        d.rectangle([cx - r * 0.95, cy - r * 0.18, cx + r * 0.95, cy + r * 0.18], outline=col, width=lw)
        for k in range(5):
            x = cx - r * 0.95 + k * r * 0.4
            d.polygon([(x, cy + r * 0.18), (x + r * 0.2, cy - r * 0.18), (x + r * 0.32, cy - r * 0.18), (x + r * 0.12, cy + r * 0.18)], fill=col)
        d.line([(cx - r * 0.75, cy + r * 0.18), (cx - r * 0.75, cy + r * 0.9)], fill=col, width=lw)
        d.line([(cx + r * 0.75, cy + r * 0.18), (cx + r * 0.75, cy + r * 0.9)], fill=col, width=lw)
    elif kind == "crosshair":
        d.ellipse([cx - r * 0.75, cy - r * 0.75, cx + r * 0.75, cy + r * 0.75], outline=col, width=lw)
        d.ellipse([cx - r * 0.1, cy - r * 0.1, cx + r * 0.1, cy + r * 0.1], fill=col)
        for (dx, dy) in [(1, 0), (-1, 0), (0, 1), (0, -1)]:
            d.line([(cx + dx * r * 0.35, cy + dy * r * 0.35), (cx + dx * r * 1.0, cy + dy * r * 1.0)], fill=col, width=lw)
    elif kind == "cross":
        t = r * 0.3
        d.polygon([(cx - t, cy - r * 0.85), (cx + t, cy - r * 0.85), (cx + t, cy - t), (cx + r * 0.85, cy - t), (cx + r * 0.85, cy + t),
                   (cx + t, cy + t), (cx + t, cy + r * 0.85), (cx - t, cy + r * 0.85), (cx - t, cy + t), (cx - r * 0.85, cy + t),
                   (cx - r * 0.85, cy - t), (cx - t, cy - t)], outline=col, width=lw)
    elif kind == "flask":
        d.line([(cx - r * 0.2, cy - r * 0.9), (cx + r * 0.2, cy - r * 0.9)], fill=col, width=lw)
        d.polygon([(cx - r * 0.18, cy - r * 0.9), (cx + r * 0.18, cy - r * 0.9), (cx + r * 0.18, cy - r * 0.25), (cx + r * 0.75, cy + r * 0.8),
                   (cx - r * 0.75, cy + r * 0.8), (cx - r * 0.18, cy - r * 0.25)], outline=col, width=lw)
        d.line([(cx - r * 0.45, cy + r * 0.35), (cx + r * 0.45, cy + r * 0.35)], fill=col, width=lw)
    elif kind == "server":
        for k in range(4):
            y = cy - r * 0.85 + k * r * 0.45
            d.rectangle([cx - r * 0.7, y, cx + r * 0.7, y + r * 0.35], outline=col, width=lw)
            d.ellipse([cx + r * 0.42, y + r * 0.12, cx + r * 0.54, y + r * 0.24], fill=col)
            d.line([(cx - r * 0.55, y + r * 0.18), (cx + r * 0.1, y + r * 0.18)], fill=col, width=lw)
    elif kind == "trefoil":
        d.ellipse([cx - r * 0.95, cy - r * 0.95, cx + r * 0.95, cy + r * 0.95], outline=col, width=lw)
        d.ellipse([cx - r * 0.14, cy - r * 0.14, cx + r * 0.14, cy + r * 0.14], fill=col)
        for k in range(3):
            a0 = -90 + k * 120 - 30
            d.pieslice([cx - r * 0.8, cy - r * 0.8, cx + r * 0.8, cy + r * 0.8], a0, a0 + 60, fill=col)
        d.ellipse([cx - r * 0.24, cy - r * 0.24, cx + r * 0.24, cy + r * 0.24], fill=(0, 0, 0, 0))
        d.ellipse([cx - r * 0.14, cy - r * 0.14, cx + r * 0.14, cy + r * 0.14], fill=col)
    elif kind.startswith("chamber"):
        num = kind.split(":")[1]
        for k, rr in enumerate([1.0, 0.82]):
            d.ellipse([cx - r * rr, cy - r * rr, cx + r * rr, cy + r * rr], outline=col, width=lw if k == 0 else max(1, lw // 2))
        for k in range(12):
            a = math.radians(k * 30)
            d.line([(cx + math.cos(a) * r * 0.86, cy + math.sin(a) * r * 0.86), (cx + math.cos(a) * r * 0.96, cy + math.sin(a) * r * 0.96)], fill=col, width=lw)
        f = ImageFont.truetype(FB, int(r * 0.55))
        tw = d.textlength(num, font=f)
        d.text((cx - tw / 2, cy - r * 0.36), num, font=f, fill=col)

def fit_font(d, text, path, start, maxw):
    size = start
    while size > 10:
        f = ImageFont.truetype(path, size * S)
        if d.textlength(text, font=f) <= maxw: return f
        size -= 1
    return ImageFont.truetype(path, 10 * S)

def make_room(rid, name, zone, clr, kind, i):
    z = ZONES[zone]
    chamber = kind.startswith("chamber")
    im = steel(i * 17 + 3, z["wash"], 0.8 if chamber else 1.0).convert("RGBA")
    d = ImageDraw.Draw(im)
    # chamber floor: containment grate circle
    if chamber:
        c = W // 2
        for rr, a in [(200, 70), (170, 45)]:
            d.ellipse([c - rr * S, c - rr * S + 10 * S, c + rr * S, c + rr * S + 10 * S], outline=(*z["col"], a), width=4 * S)
        for k in range(-150, 151, 30):
            d.line([(c + k * S, c - 140 * S + 10 * S), (c + k * S, c + 160 * S)], fill=(10, 10, 12, 90), width=3 * S)
    # icon watermark
    lay = Image.new("RGBA", (W, W), (0, 0, 0, 0))
    icon(kind, lay, W // 2, W // 2 + 18 * S, 120 * S, (*[min(255, int(v * 1.1)) for v in z["col"]], 255))
    lay = Image.blend(Image.new("RGBA", (W, W), (0, 0, 0, 0)), lay, 0.34)
    im = Image.alpha_composite(im, lay)
    d = ImageDraw.Draw(im)
    # borders
    if kind == "barrier":
        hazard_band(d, (230, 190, 40), 18 * S)
    elif kind == "gate":
        hazard_band(d, (60, 200, 100), 14 * S)
    elif kind == "trefoil":
        hazard_band(d, (235, 60, 30), 18 * S)
    else:
        d.rectangle([0, 0, W - 1, W - 1], outline=z["col"], width=10 * S)
        corner_brackets(d, (230, 230, 230), 22 * S, 46 * S, 4 * S)
    # header strip
    hdr = Image.new("RGBA", (W, W), (0, 0, 0, 0))
    hd = ImageDraw.Draw(hdr)
    hd.rectangle([24 * S, 26 * S, W - 24 * S, 118 * S], fill=(6, 7, 9, 205))
    hd.rectangle([24 * S, 26 * S, 32 * S, 118 * S], fill=(*z["col"], 255))
    im = Image.alpha_composite(im, hdr)
    d = ImageDraw.Draw(im)
    f = fit_font(d, name, FC, 46, W - 90 * S)
    d.text((44 * S, 34 * S), name, font=f, fill=(240, 240, 240))
    fz = font(FM, 16)
    d.text((46 * S, 90 * S), z["name"] + ("  //  CONTAINMENT" if chamber else ""), font=fz, fill=(*[min(255, v + 40) for v in z["col"]],))
    # footer strip for dynamic text
    ft = Image.new("RGBA", (W, W), (0, 0, 0, 0))
    fd = ImageDraw.Draw(ft)
    fd.rectangle([24 * S, W - 92 * S, W - 24 * S, W - 26 * S], fill=(6, 7, 9, 175))
    im = Image.alpha_composite(im, ft)
    d = ImageDraw.Draw(im)
    # keycard badge
    kx, ky = 36 * S, W - 84 * S
    d.rounded_rectangle([kx, ky, kx + 84 * S, ky + 50 * S], radius=8 * S, fill=CLR[clr], outline=(20, 20, 20), width=3 * S)
    d.rectangle([kx + 8 * S, ky + 10 * S, kx + 26 * S, ky + 24 * S], fill=(230, 200, 90), outline=(40, 30, 10), width=S)
    fb = font(FB, 26)
    d.text((kx + 34 * S, ky + 8 * S), "L" + str(clr), font=fb, fill=(15, 15, 15))
    im = im.convert("RGB").resize((512, 512), Image.LANCZOS)
    im.save(f"{OUT}/{rid}.jpg", quality=90)

for i, r in enumerate(ROOMS):
    make_room(*r, i)
print("rooms done")
