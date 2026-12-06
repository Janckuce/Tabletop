"""Standee art for agents and SCPs. Original procedural silhouettes (no reproduced artwork)."""
import math, os
from PIL import Image, ImageDraw, ImageFont, ImageFilter

OUT = "/home/claude/scp/art/out/figs"
os.makedirs(OUT, exist_ok=True)
S = 2
W, H = 512 * S, 1024 * S
FB = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
FC = "/usr/share/fonts/truetype/dejavu/DejaVuSansCondensed-Bold.ttf"
FM = "/usr/share/fonts/truetype/dejavu/DejaVuSansMono-Bold.ttf"
OUTLINE = (12, 12, 14, 255)

def P(*pts):  # scale points authored in 512x1024 space
    return [(x * S, y * S) for x, y in pts]

def box(x0, y0, x1, y1): return [x0 * S, y0 * S, x1 * S, y1 * S]

def shade(c, f): return tuple(max(0, min(255, int(v * f))) for v in c[:3]) + (255,)

def finish(fig, plate_col, title, sub, sub_col=(230, 230, 230), fname="x"):
    # outline via dilated alpha
    a = fig.split()[3]
    o = a.filter(ImageFilter.MaxFilter(13))
    outl = Image.new("RGBA", fig.size, OUTLINE)
    outl.putalpha(o)
    im = Image.alpha_composite(outl, fig)
    # soft rim light
    d = ImageDraw.Draw(im)
    # nameplate
    d.rounded_rectangle(box(40, 880, 472, 1004), radius=18 * S, fill=(10, 11, 14, 255), outline=plate_col, width=6 * S)
    d.rectangle(box(40, 880, 472, 900), fill=plate_col)
    def fit(text, path, size, maxw):
        while size > 10:
            f = ImageFont.truetype(path, size * S)
            if d.textlength(text, font=f) <= maxw * S: return f
            size -= 1
        return ImageFont.truetype(path, 10 * S)
    f1 = fit(title, FC, 54, 400)
    tw = d.textlength(title, font=f1)
    d.text(((W - tw) / 2, 902 * S), title, font=f1, fill=(240, 240, 240))
    f2 = fit(sub, FM, 24, 400)
    tw = d.textlength(sub, font=f2)
    d.text(((W - tw) / 2, 964 * S), sub, font=f2, fill=sub_col)
    im = im.resize((512, 1024), Image.LANCZOS)
    im.save(f"{OUT}/{fname}.png")
    return im

# ------------------------------------------------------------------ agents
SKIN = (196, 160, 132, 255)

def base_body(d, suit, shirt=None, legs=(34, 36, 42, 255), boots=(20, 20, 22, 255)):
    # legs
    d.rounded_rectangle(box(190, 560, 248, 840), radius=20 * S, fill=legs)
    d.rounded_rectangle(box(264, 560, 322, 840), radius=20 * S, fill=legs)
    d.rounded_rectangle(box(180, 810, 252, 860), radius=14 * S, fill=boots)
    d.rounded_rectangle(box(260, 810, 332, 860), radius=14 * S, fill=boots)
    # torso
    d.polygon(P((150, 270), (362, 270), (346, 590), (166, 590)), fill=suit)
    d.rounded_rectangle(box(148, 262, 364, 320), radius=40 * S, fill=suit)
    # arms
    d.rounded_rectangle(box(104, 280, 160, 560), radius=26 * S, fill=shade(suit, 0.85))
    d.rounded_rectangle(box(352, 280, 408, 560), radius=26 * S, fill=shade(suit, 0.85))
    d.ellipse(box(106, 530, 158, 586), fill=SKIN)
    d.ellipse(box(354, 530, 406, 586), fill=SKIN)
    # neck & head
    d.rectangle(box(232, 232, 280, 276), fill=shade(SKIN, 0.9))
    d.ellipse(box(196, 120, 316, 250), fill=SKIN)

def agent(key):
    fig = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    d = ImageDraw.Draw(fig)
    if key == "field":
        suit = (40, 44, 54, 255)
        base_body(d, suit)
        d.polygon(P((226, 270), (286, 270), (256, 380)), fill=(235, 235, 235, 255))
        d.polygon(P((250, 280), (262, 280), (268, 380), (256, 400), (244, 380)), fill=(200, 45, 45, 255))
        d.polygon(P((196, 160), (316, 160), (316, 130), (256, 108), (196, 130)), fill=(30, 26, 24, 255))  # hair
        d.rounded_rectangle(box(204, 170, 252, 196), radius=8 * S, fill=(15, 15, 18, 255))
        d.rounded_rectangle(box(260, 170, 308, 196), radius=8 * S, fill=(15, 15, 18, 255))
        d.line(P((252, 182), (260, 182)), fill=(15, 15, 18, 255), width=4 * S)
        d.line(P((330, 300), (346, 360)), fill=(160, 160, 170, 255), width=3 * S)  # earpiece wire
        return finish(fig, (224, 80, 80, 255), "FIELD AGENT", "4 ACTIONS / TURN", fname="agent_field")
    if key == "research":
        coat = (236, 238, 242, 255)
        base_body(d, coat, legs=(60, 66, 80, 255))
        d.polygon(P((222, 270), (290, 270), (256, 360)), fill=(80, 130, 230, 255))
        d.line(P((256, 360), (256, 590)), fill=(180, 184, 190, 255), width=4 * S)
        d.polygon(P((196, 165), (316, 165), (310, 125), (256, 104), (202, 125)), fill=(110, 80, 50, 255))
        d.ellipse(box(208, 172, 248, 204), outline=(30, 30, 30, 255), width=4 * S)
        d.ellipse(box(264, 172, 304, 204), outline=(30, 30, 30, 255), width=4 * S)
        d.line(P((248, 186), (264, 186)), fill=(30, 30, 30, 255), width=4 * S)
        d.rounded_rectangle(box(330, 420, 420, 540), radius=6 * S, fill=(150, 110, 70, 255))  # clipboard
        d.rectangle(box(344, 436, 406, 530), fill=(245, 245, 245, 255))
        for k in range(4): d.line(P((352, 452 + k * 18), (398, 452 + k * 18)), fill=(120, 120, 120, 255), width=3 * S)
        d.rectangle(box(296, 330, 330, 350), fill=(90, 140, 240, 255))  # badge
        return finish(fig, (106, 154, 255, 255), "RESEARCHER", "+1 INTEL ON RESEARCH", fname="agent_research")
    if key == "security":
        uni = (36, 52, 70, 255)
        base_body(d, uni)
        d.rounded_rectangle(box(166, 300, 346, 520), radius=20 * S, fill=(28, 30, 34, 255))  # vest
        d.rectangle(box(180, 330, 236, 370), fill=(60, 64, 70, 255))
        d.rectangle(box(276, 330, 332, 370), fill=(60, 64, 70, 255))
        d.text((206 * S, 410 * S), "SECURITY", font=ImageFont.truetype(FC, 20 * S), fill=(220, 220, 220, 255))
        d.rectangle(box(170, 560, 342, 580), fill=(20, 20, 22, 255))  # belt
        d.rounded_rectangle(box(396, 520, 416, 660), radius=8 * S, fill=(20, 20, 22, 255))  # baton
        d.pieslice(box(188, 96, 324, 210), 180, 360, fill=(30, 40, 56, 255))  # cap
        d.rectangle(box(188, 148, 324, 162), fill=(76, 200, 100, 255))
        d.polygon(P((256, 150), (346, 150), (330, 166), (256, 166)), fill=(20, 24, 30, 255))
        return finish(fig, (76, 200, 100, 255), "SECURITY OFFICER", "+1 DIE  |  CHECKPOINT LOCKDOWN", fname="agent_security")
    if key == "contain":
        suit = (232, 196, 48, 255)
        base_body(d, suit, legs=shade(suit, 0.85), boots=(40, 40, 40, 255))
        d.ellipse(box(176, 96, 336, 270), fill=suit)  # hood
        d.rounded_rectangle(box(204, 140, 308, 220), radius=30 * S, fill=(40, 70, 80, 255))  # visor
        d.polygon(P((214, 150), (250, 150), (226, 200)), fill=(120, 190, 210, 255))
        d.rounded_rectangle(box(220, 230, 292, 262), radius=10 * S, fill=(50, 50, 50, 255))  # respirator
        d.ellipse(box(150, 250, 200, 300), fill=(50, 50, 50, 255))
        d.ellipse(box(312, 250, 362, 300), fill=(50, 50, 50, 255))
        for k in range(3): d.line(P((166, 380 + k * 60), (346, 380 + k * 60)), fill=shade(suit, 0.75), width=4 * S)
        d.rounded_rectangle(box(220, 400, 292, 460), radius=8 * S, fill=(20, 20, 20, 255))
        d.text((231 * S, 410 * S), "☢", font=ImageFont.truetype(FB, 36 * S), fill=suit)
        return finish(fig, (242, 204, 51, 255), "CONTAINMENT SPECIALIST", "+2 CONTAIN  |  -1 INTEL COST", fname="agent_contain")
    if key == "medic":
        coat = (244, 244, 246, 255)
        base_body(d, coat, legs=(90, 160, 170, 255))
        d.polygon(P((222, 270), (290, 270), (256, 350)), fill=(90, 160, 170, 255))
        d.rectangle(box(104, 330, 160, 380), fill=(200, 40, 40, 255))  # armband
        d.rectangle(box(124, 334, 140, 376), fill=(255, 255, 255, 255))
        d.rectangle(box(112, 348, 152, 362), fill=(255, 255, 255, 255))
        d.arc(box(200, 250, 312, 400), 20, 160, fill=(40, 40, 40, 255), width=5 * S)  # stethoscope
        d.ellipse(box(292, 380, 316, 404), fill=(150, 150, 160, 255))
        d.polygon(P((196, 165), (316, 165), (310, 120), (256, 100), (202, 120)), fill=(40, 30, 24, 255))
        d.rounded_rectangle(box(212, 196, 300, 236), radius=12 * S, fill=(150, 210, 220, 255))  # mask
        d.rounded_rectangle(box(324, 470, 412, 540), radius=10 * S, fill=(200, 40, 40, 255))  # kit
        d.rectangle(box(362, 482, 374, 528), fill=(255, 255, 255, 255))
        d.rectangle(box(344, 499, 392, 511), fill=(255, 255, 255, 255))
        return finish(fig, (240, 240, 240, 255), "MEDICAL OFFICER", "TREAT: HEAL 2", fname="agent_medic")
    if key == "mtf":
        arm = (30, 32, 36, 255)
        base_body(d, arm, legs=(40, 42, 46, 255))
        d.rounded_rectangle(box(160, 290, 352, 540), radius=24 * S, fill=(46, 50, 56, 255))
        for k in range(3): d.rounded_rectangle(box(178 + k * 60, 330, 226 + k * 60, 400), radius=6 * S, fill=(62, 66, 74, 255))
        d.ellipse(box(186, 92, 326, 236), fill=(40, 44, 50, 255))  # helmet
        d.rounded_rectangle(box(200, 150, 312, 196), radius=18 * S, fill=(176, 112, 240, 255))  # visor
        d.rectangle(box(206, 156, 306, 166), fill=(220, 190, 255, 255))
        # rifle
        d.polygon(P((90, 470), (420, 380), (428, 404), (98, 494)), fill=(18, 18, 20, 255))
        d.rectangle(box(250, 420, 276, 480), fill=(18, 18, 20, 255))
        d.text((200 * S, 438 * S), "ε-11", font=ImageFont.truetype(FB, 26 * S), fill=(176, 112, 240, 255))
        return finish(fig, (176, 112, 240, 255), "MTF OPERATIVE", "EPSILON-11  |  +2 DICE", fname="agent_mtf")

# ------------------------------------------------------------------ SCPs
CLASS_COL = {"Safe": (70, 200, 100, 255), "Euclid": (240, 190, 40, 255), "Keter": (220, 40, 40, 255)}

def scp(sid):
    fig = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    d = ImageDraw.Draw(fig)
    if sid == "173":
        con = (150, 138, 120, 255); dk = shade(con, 0.75)
        d.polygon(P((196, 300), (316, 300), (330, 600), (182, 600)), fill=con)            # torso slab
        d.polygon(P((188, 590), (238, 590), (232, 850), (194, 850)), fill=dk)            # legs
        d.polygon(P((274, 590), (324, 590), (318, 850), (280, 850)), fill=dk)
        d.polygon(P((150, 310), (196, 300), (176, 560), (140, 556)), fill=dk)            # arms
        d.polygon(P((316, 300), (362, 310), (372, 556), (336, 560)), fill=dk)
        d.polygon(P((206, 140), (306, 140), (316, 290), (196, 290)), fill=con)            # block head
        for (x0, y0, x1, y1) in [(210, 330, 250, 420), (290, 380, 260, 470), (230, 640, 216, 720), (220, 170, 250, 240)]:
            d.line(P((x0, y0), (x1, y1)), fill=(80, 72, 62, 255), width=4 * S)            # cracks
        for (x, y) in [(186, 600), (326, 600), (204, 290)]:
            d.line(P((x, y), (x + 10, y + 34)), fill=(110, 60, 40, 255), width=5 * S)    # rebar
        d.line(P((222, 196), (240, 196)), fill=(60, 50, 44, 255), width=6 * S)
        d.line(P((272, 196), (290, 196)), fill=(60, 50, 44, 255), width=6 * S)
        title, nick, cls = "SCP-173", "THE SCULPTURE", "Euclid"
    elif sid == "096":
        pale = (226, 222, 214, 255); dk = shade(pale, 0.82)
        d.polygon(P((218, 260), (294, 260), (300, 560), (212, 560)), fill=pale)          # gaunt torso
        for k in range(5): d.line(P((222, 300 + k * 26), (290, 300 + k * 26)), fill=dk, width=3 * S)
        d.polygon(P((214, 550), (240, 550), (236, 850), (220, 850)), fill=dk)            # thin legs
        d.polygon(P((272, 550), (298, 550), (292, 850), (276, 850)), fill=dk)
        d.ellipse(box(214, 100, 298, 220), fill=pale)                                    # head
        d.polygon(P((214, 262), (190, 290), (206, 190), (236, 200)), fill=dk)   # forearms raised to face
        d.polygon(P((298, 262), (322, 290), (306, 190), (276, 200)), fill=dk)
        d.ellipse(box(198, 128, 258, 206), fill=pale)                            # hands covering face
        d.ellipse(box(254, 128, 314, 206), fill=pale)
        for k in range(4):
            d.line(P((210 + k * 12, 136), (214 + k * 12, 168)), fill=dk, width=3 * S)
            d.line(P((266 + k * 12, 136), (270 + k * 12, 168)), fill=dk, width=3 * S)
        d.polygon(P((200, 560), (312, 560), (304, 590), (208, 590)), fill=dk)
        title, nick, cls = "SCP-096", "THE SHY GUY", "Euclid"
    elif sid == "106":
        tar = (34, 30, 26, 255); rot = (60, 54, 44, 255)
        d.polygon(P((190, 270), (322, 270), (340, 620), (172, 620)), fill=rot)
        d.polygon(P((186, 600), (236, 600), (240, 840), (190, 840)), fill=tar)
        d.polygon(P((276, 600), (326, 600), (322, 840), (272, 840)), fill=tar)
        d.polygon(P((150, 290), (196, 280), (190, 600), (146, 590)), fill=tar)
        d.polygon(P((316, 280), (362, 290), (366, 590), (322, 600)), fill=tar)
        d.ellipse(box(200, 120, 312, 260), fill=rot)
        d.ellipse(box(220, 170, 244, 194), fill=(10, 8, 6, 255))
        d.ellipse(box(268, 170, 292, 194), fill=(10, 8, 6, 255))
        d.arc(box(224, 200, 288, 240), 200, 340, fill=(10, 8, 6, 255), width=5 * S)
        for (x, y, l) in [(200, 300, 90), (300, 340, 120), (240, 420, 70), (330, 560, 60), (160, 560, 80), (260, 610, 50)]:
            d.rounded_rectangle(box(x, y, x + 12, y + l), radius=6 * S, fill=(14, 12, 10, 255))   # dripping corrosion
            d.ellipse(box(x - 3, y + l - 6, x + 15, y + l + 12), fill=(14, 12, 10, 255))
        d.ellipse(box(120, 820, 392, 870), fill=(14, 12, 10, 255))                          # puddle
        title, nick, cls = "SCP-106", "THE OLD MAN", "Keter"
    elif sid == "049":
        robe = (26, 26, 30, 255); robe2 = (40, 40, 46, 255)
        d.polygon(P((196, 250), (316, 250), (370, 850), (142, 850)), fill=robe)             # robe
        d.polygon(P((256, 260), (300, 260), (336, 850), (256, 850)), fill=robe2)
        d.polygon(P((150, 280), (200, 260), (186, 560), (140, 560)), fill=robe2)
        d.polygon(P((312, 260), (362, 280), (372, 560), (326, 560)), fill=robe2)
        d.ellipse(box(140, 540, 186, 586), fill=(30, 30, 30, 255))
        d.ellipse(box(326, 540, 372, 586), fill=(30, 30, 30, 255))
        d.ellipse(box(206, 120, 306, 240), fill=(214, 206, 190, 255))                       # mask
        d.polygon(P((250, 180), (262, 180), (360, 300), (340, 306)), fill=(200, 190, 170, 255))  # beak
        d.polygon(P((256, 196), (340, 306), (300, 290)), fill=(170, 160, 140, 255))
        d.ellipse(box(222, 160, 250, 188), fill=(20, 20, 20, 255), outline=(150, 120, 60, 255), width=4 * S)
        d.ellipse(box(262, 160, 290, 188), fill=(20, 20, 20, 255), outline=(150, 120, 60, 255), width=4 * S)
        d.polygon(P((196, 140), (316, 140), (306, 100), (206, 100)), fill=robe)              # hood
        d.rounded_rectangle(box(300, 520, 360, 600), radius=8 * S, fill=(90, 60, 30, 255))  # bag
        title, nick, cls = "SCP-049", "THE PLAGUE DOCTOR", "Euclid"
    elif sid == "939":
        red = (160, 36, 32, 255); dk = shade(red, 0.7)
        d.polygon(P((150, 460), (360, 430), (380, 560), (170, 600)), fill=red)               # body (low quadruped, seen sideways)
        for (x0, x1) in [(160, 190), (210, 240), (300, 330), (340, 368)]:
            d.polygon(P((x0, 560), (x1, 560), (x1 + 6, 850), (x0 - 6, 850)), fill=dk)
        d.polygon(P((350, 430), (440, 380), (470, 420), (382, 520)), fill=red)               # long head
        d.polygon(P((382, 470), (476, 430), (470, 470), (390, 520)), fill=dk)                # jaw
        for k in range(6): d.polygon(P((392 + k * 14, 468 - k * 6), (398 + k * 14, 490 - k * 6), (404 + k * 14, 466 - k * 6)), fill=(240, 230, 210, 255))
        d.polygon(P((150, 470), (60, 420), (64, 440), (150, 500)), fill=dk)                  # tail
        for k in range(5): d.line(P((190 + k * 34, 470), (200 + k * 34, 560)), fill=dk, width=4 * S)
        title, nick, cls = "SCP-939", "WITH MANY VOICES", "Keter"
    elif sid == "682":
        g = (70, 100, 56, 255); dk = shade(g, 0.7)
        d.polygon(P((120, 400), (400, 360), (420, 640), (110, 660)), fill=g)                # massive body
        d.polygon(P((130, 640), (200, 640), (190, 850), (120, 850)), fill=dk)               # legs
        d.polygon(P((330, 620), (410, 620), (420, 850), (340, 850)), fill=dk)
        d.polygon(P((300, 380), (440, 250), (490, 300), (400, 420)), fill=g)                 # head
        d.polygon(P((400, 330), (500, 300), (490, 340), (410, 400)), fill=dk)                # jaw
        for k in range(5): d.polygon(P((410 + k * 16, 326 - k * 5), (416 + k * 16, 346 - k * 5), (422 + k * 16, 322 - k * 5)), fill=(240, 236, 220, 255))
        d.ellipse(box(430, 262, 450, 282), fill=(250, 200, 30, 255))
        for k in range(7): d.polygon(P((140 + k * 40, 396 - k * 4), (160 + k * 40, 340 - k * 4), (180 + k * 40, 392 - k * 4)), fill=dk)  # spines
        for (x, y) in [(180, 480), (260, 520), (320, 450), (220, 590)]:
            d.line(P((x, y), (x + 40, y + 30)), fill=(150, 30, 30, 255), width=6 * S)       # scars
        d.polygon(P((120, 420), (30, 520), (50, 540), (120, 470)), fill=dk)                  # tail
        title, nick, cls = "SCP-682", "HARD-TO-DESTROY REPTILE", "Keter"
    elif sid == "999":
        o = (255, 140, 30, 255); hi = (255, 190, 100, 255)
        d.ellipse(box(110, 520, 402, 850), fill=o)
        d.ellipse(box(170, 470, 340, 640), fill=o)
        d.ellipse(box(180, 540, 260, 600), fill=hi)
        d.ellipse(box(214, 620, 238, 650), fill=(40, 20, 10, 255))
        d.ellipse(box(274, 620, 298, 650), fill=(40, 20, 10, 255))
        d.arc(box(220, 650, 300, 710), 20, 160, fill=(40, 20, 10, 255), width=6 * S)
        for (x, y) in [(150, 560), (360, 600), (130, 760)]:
            d.ellipse(box(x, y, x + 24, y + 24), fill=hi)
        title, nick, cls = "SCP-999", "THE TICKLE MONSTER", "Safe"
    return finish(fig, CLASS_COL[cls], title, nick + "  |  " + cls.upper(), fname="scp_" + sid)

ims = [agent(k) for k in ["field", "research", "security", "contain", "medic", "mtf"]]
ims += [scp(s) for s in ["173", "096", "106", "049", "939", "682", "999"]]
sheet = Image.new("RGBA", (7 * 200, 2 * 400), (40, 40, 44, 255))
for i, im in enumerate(ims):
    t = im.resize((200, 400), Image.LANCZOS)
    sheet.alpha_composite(t, ((i % 7) * 200, (i // 7) * 400))
sheet.save("/home/claude/scp/art/out/figs_sheet.png")
print("figs done")
