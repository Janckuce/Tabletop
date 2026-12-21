"""Shared data for Cedars Under Fire: map geometry used by the art and the Lua engine.

Every front is a tug-of-war track. Index 0 is the Lebanese heartland end,
the last index is the Israeli end. The front line sits on one space (the contested
space); Lebanon holds the spaces below it, Israel the spaces above it.
"""
TITLE = "Cedars Under Fire"
SUBTITLE = "Lebanon against Israel, June 1982 - June 1985"

# Map window (degrees) and projection
LON0, LON1 = 34.70, 36.80
LAT0, LAT1 = 32.55, 34.45
BOARD_W, BOARD_H = 4096, 3072
MAP_W = 2830   # map occupies the left part of the board; tracks on the right

# space flags: cap = end space (capital / heartland), city = owner's defender +1 (Beirut +2),
# mtn = mountain, either defender +1, key = Lebanon loses/gains morale when it changes hands,
# border = the international line (or the 1967 line on the Golan)
FRONTS = [
    dict(id="COAST", name="Coastal Road", short="Coast", base=1, sz=5, border=6, start=6, value=3,
         spaces=[
             ("BEIRUT", 33.888, 35.495, "cap city"),
             ("Khalde", 33.775, 35.480, ""),
             ("Damour", 33.700, 35.455, ""),
             ("Sidon", 33.560, 35.375, "city key"),
             ("Zahrani", 33.480, 35.345, ""),
             ("Tyre", 33.272, 35.196, "city key"),
             ("Naqoura", 33.118, 35.139, "border"),
             ("Nahariya", 33.006, 35.095, ""),
             ("Acre", 32.927, 35.080, "city"),
             ("HAIFA", 32.800, 34.990, "cap city"),
         ]),
    dict(id="MOUNT", name="Mountain Road", short="Mountain", base=2, sz=4, border=6, start=4, value=2,
         spaces=[
             ("ALEY", 33.806, 35.600, "cap mtn"),
             ("Beiteddine", 33.695, 35.580, "mtn"),
             ("Jezzine", 33.542, 35.585, "mtn key"),
             ("Nabatieh", 33.378, 35.484, ""),
             ("Beaufort", 33.325, 35.530, "mtn key"),
             ("Marjayoun", 33.360, 35.592, ""),
             ("Metula", 33.278, 35.578, "border"),
             ("Kiryat Shmona", 33.207, 35.570, ""),
             ("Hula Valley", 33.085, 35.610, ""),
             ("SAFED", 32.965, 35.496, "cap city mtn"),
         ]),
    dict(id="BEKAA", name="Bekaa Valley", short="Bekaa", base=2, sz=4, border=5, start=4, value=2,
         spaces=[
             ("CHTAURA", 33.815, 35.850, "cap"),
             ("Joub Jannine", 33.630, 35.780, ""),
             ("Rashaya", 33.500, 35.843, "mtn"),
             ("Hasbaya", 33.398, 35.685, "mtn"),
             ("Shebaa", 33.350, 35.735, "mtn"),
             ("Majdal Shams", 33.268, 35.770, "border mtn"),
             ("Banias", 33.248, 35.694, ""),
             ("Katzrin", 32.990, 35.690, ""),
             ("TIBERIAS", 32.795, 35.531, "cap city"),
         ]),
]

def proj(lat, lon):
    import math
    k = MAP_W / ((LON1 - LON0) * math.cos(math.radians(33.5)))
    return ((lon - LON0) * math.cos(math.radians(33.5)) * k, (LAT1 - lat) * k)

# turn calendar
TURNS = (["6 Jun 1982", "13 Jun 1982", "20 Jun 1982", "27 Jun 1982", "4 Jul 1982", "11 Jul 1982",
          "18 Jul 1982", "25 Jul 1982", "1 Aug 1982", "8 Aug 1982", "15 Aug 1982", "22 Aug 1982",
          "29 Aug 1982", "5 Sep 1982", "12 Sep 1982", "19 Sep 1982", "26 Sep 1982"] +
         ["Nov-Dec 1982", "Jan-Feb 1983", "Mar-Apr 1983", "May-Jun 1983", "Jul-Aug 1983", "Sep-Oct 1983",
          "Nov-Dec 1983", "Jan-Feb 1984", "Mar-Apr 1984", "May-Jun 1984", "Jul-Aug 1984", "Sep-Oct 1984",
          "Nov-Dec 1984", "Jan-Feb 1985", "Mar-Apr 1985", "May-Jun 1985"])
PHASE2_TURN = 18

# side tracks drawn on the right column: id, label, min, max
TRACKS = [
    ("LMOR", "Lebanese Morale", 0, 10),
    ("STAB", "Stability", 0, 10),
    ("FUND", "Funds", 0, 15),
    ("IMOR", "Israeli Morale", 0, 10),
    ("AIR", "Israeli Air Superiority", 0, 6),
    ("US", "US Pressure on Israel", 0, 10),
]
PATRONS = [("SYR", "Syria", 0, 4), ("PLO", "PLO in Lebanon", 0, 4), ("IRN", "Iran", 0, 2), ("RES", "Resistance", 0, 3)]
FACTIONS = [("LAF", "Lebanese Army"), ("LF", "Lebanese Forces"), ("PSP", "Druze PSP"), ("AMAL", "Amal"), ("LNM", "Murabitun / LNM")]
