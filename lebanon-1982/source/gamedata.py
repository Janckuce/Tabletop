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

# Every track runs from BEIRUT (space 0, shared by all three) south to an Israeli city (space 8).
# The marker on each track is an Israeli army. Israel advances it towards Beirut; you push it back.
# Space 5 (gold ring) is the deepest position that still counts as the border strip.
# Pushing an army back past space 8 takes that Israeli city.
# flags: cap = Beirut / Israeli city, city, mtn (Israeli advances into it can stall), gold, start
BEIRUT_LL = (33.888, 35.495)
FRONTS = [
    dict(id="COAST", name="Coastal Road", short="Coast", start=6, gold=5,
         spaces=[
             ("BEIRUT", 33.888, 35.495, "cap"),
             ("Khalde", 33.775, 35.480, ""),
             ("Damour", 33.700, 35.455, ""),
             ("Sidon", 33.560, 35.375, "city"),
             ("Tyre", 33.272, 35.196, "city"),
             ("Naqoura", 33.118, 35.139, "gold"),
             ("Nahariya", 33.006, 35.095, "start"),
             ("Acre", 32.927, 35.080, "city"),
             ("HAIFA", 32.800, 34.990, "cap"),
         ]),
    dict(id="MOUNT", name="Mountain Road", short="Mountain", start=6, gold=5,
         spaces=[
             ("BEIRUT", 33.888, 35.495, "cap"),
             ("Aley", 33.806, 35.600, "mtn"),
             ("Beiteddine", 33.695, 35.580, "mtn"),
             ("Jezzine", 33.542, 35.585, "mtn"),
             ("Nabatieh", 33.378, 35.484, ""),
             ("Beaufort", 33.325, 35.530, "mtn gold"),
             ("Marjayoun", 33.360, 35.592, "start"),
             ("Metula", 33.278, 35.578, ""),
             ("SAFED", 32.965, 35.496, "cap mtn"),
         ]),
    dict(id="BEKAA", name="Bekaa Road", short="Bekaa", start=6, gold=5,
         spaces=[
             ("BEIRUT", 33.888, 35.495, "cap"),
             ("Sofar", 33.808, 35.705, "mtn"),
             ("Chtaura", 33.815, 35.850, ""),
             ("Joub Jannine", 33.630, 35.780, ""),
             ("Rashaya", 33.500, 35.843, "mtn"),
             ("Hasbaya", 33.398, 35.685, "mtn gold"),
             ("Majdal Shams", 33.268, 35.770, "start mtn"),
             ("Katzrin", 32.990, 35.690, ""),
             ("TIBERIAS", 32.795, 35.531, "cap"),
         ]),
]

def proj(lat, lon):
    import math
    k = MAP_W / ((LON1 - LON0) * math.cos(math.radians(33.5)))
    return ((lon - LON0) * math.cos(math.radians(33.5)) * k, (LAT1 - lat) * k)

ERAS = [("I", "Invasion", "Jun-Sep 1982"), ("II", "Occupation", "Oct 1982-1983"), ("III", "Withdrawal", "1984-1985")]

# side tracks drawn on the right column: id, label, min, max
TRACKS = [
    ("LMOR", "Lebanese Morale", 0, 10),
    ("FUND", "Funds", 0, 8),
    ("DEP", "Syrian Dependency", 0, 10),
    ("US", "US Pressure on Israel", 0, 6),
    ("RESV", "Israeli Resolve", 0, 10),
    ("RES", "Resistance", 0, 2),
]
FACTIONS = [("LF", "Lebanese Forces"), ("PSP", "Druze PSP"), ("AMAL", "Amal"), ("LNM", "Murabitun / LNM"), ("LAF", "Lebanese Army")]
