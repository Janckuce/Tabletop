"""Assemble the Tabletop Simulator save for Cedars Under Fire.

Usage: python3 build_save.py <coords.json> <out-dir>
Writes: global.lua (engine + generated data), global.xml, the save .json and its thumbnail.
"""
import json, os, sys
sys.path.insert(0, os.path.dirname(__file__))
from gamedata import *
from rules_text import RULES

HERE = os.path.dirname(os.path.abspath(__file__))
coords = json.load(open(sys.argv[1]))
OUT = sys.argv[2]
os.makedirs(OUT, exist_ok=True)


def lua(v):
    if isinstance(v, bool):
        return "true" if v else "false"
    if isinstance(v, (int, float)):
        return repr(round(v, 5)) if isinstance(v, float) else str(v)
    if isinstance(v, str):
        return json.dumps(v)
    if isinstance(v, (list, tuple)):
        return "{" + ", ".join(lua(x) for x in v) + "}"
    if isinstance(v, dict):
        return "{" + ", ".join("%s = %s" % (k, lua(x)) for k, x in v.items()) + "}"
    raise TypeError(v)


fronts = []
for f in FRONTS:
    d = {k: f[k] for k in ("id", "name", "short", "base", "sz", "border", "start", "value")}
    d["spaces"] = [{"name": n, "flags": fl} for n, _, _, fl in f["spaces"]]
    fronts.append(d)
gen = "\n".join([
    "FRONTS = " + lua(fronts),
    "TURNS = " + lua(TURNS),
    "PHASE2_TURN = %d" % PHASE2_TURN,
    "TRACKS = " + lua([list(t) for t in TRACKS]),
    "PATRONS = " + lua([list(t) for t in PATRONS]),
    "COORDS = " + lua({k: coords[k] for k in ("fronts", "tracks", "patrons", "factions", "turns")}),
    "RULES_TEXT = [==[" + RULES + "]==]",
])
engine = open(os.path.join(HERE, "engine.lua")).read().replace("--@@GENERATED@@", gen)
open(os.path.join(OUT, "global.lua"), "w").write(engine)

# ------------------------------------------------------------------ XML UI
X = []
A = X.append
A('''<Defaults>
    <Text color="#E6E2D6" fontSize="14" />
    <Button fontSize="13" textColor="#FFFFFF" colors="#2A3A2E|#3B5A42|#1B261E|#2A2A2A" tooltipBackgroundColor="#0B110DF8" tooltipTextColor="#EEEEEE" tooltipBorderColor="#1C6B37" tooltipPosition="Left" />
    <Text class="h" fontSize="16" fontStyle="Bold" color="#8FD19E" alignment="MiddleLeft" />
</Defaults>''')
A('''<Panel id="topBar" active="false" rectAlignment="UpperCenter" offsetXY="0 -6" width="1560" height="38" color="#0A100CEE" outline="#1C6B37" outlineSize="2 2">
    <Text id="statusText" rectAlignment="MiddleLeft" offsetXY="12 0" width="1300" height="38" alignment="MiddleLeft" fontSize="14">CEDARS UNDER FIRE</Text>
    <Button id="flipBtn2" onClick="uiClick" rectAlignment="MiddleRight" offsetXY="-124 0" width="110" height="28" tooltip="Turn the map 180 degrees if it shows upside down.">Flip board</Button>
    <Button id="btnHide" onClick="uiClick" rectAlignment="MiddleRight" offsetXY="-6 0" width="110" height="28">Hide panel</Button>
</Panel>''')
A('<Panel id="mainPanel" active="false" rectAlignment="UpperRight" offsetXY="-8 -50" width="560" height="890" color="#0A100CEE" outline="#1C6B37" outlineSize="2 2">')
y = -8
A('<Text class="h" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="26">FRONTS</Text>' % y)
y -= 30
for f in FRONTS:
    i = f["id"]
    A('<Text id="fr_%s" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="24" alignment="MiddleLeft" fontSize="14">%s</Text>' % (i, y, f["name"]))
    A('<Text id="fi_%s" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="22" alignment="MiddleLeft" fontSize="12" color="#B9B5A8">-</Text>' % (i, y - 24))
    A('<Button id="atk_%s" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="12 %d" width="200" height="30">Attack</Button>' % (i, y - 50))
    A('<Button id="fort_%s" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="222 %d" width="200" height="30" tooltip="+1 defence on this front (up to +2). Each Israeli attack here removes one. 1 action, 1 Fund.">Fortify (1 Fund)</Button>' % (i, y - 50))
    y -= 92
y -= 6
A('<Text class="h" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="26">FACTIONS (hover for effects)</Text>' % y)
y -= 30
for fid, name in FACTIONS:
    A('<Text id="fa_%s" rectAlignment="UpperLeft" offsetXY="12 %d" width="370" height="30" alignment="MiddleLeft">%s</Text>' % (fid, y, name))
    A('<Button id="neg_%s" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="392 %d" width="156" height="28" tooltip="Loyalty +1 (once per faction per turn). 1 action, 2 Funds.">Negotiate (2 Funds)</Button>' % (fid, y))
    y -= 34
y -= 6
A('<Text class="h" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="26">PATRONS AND DIPLOMACY</Text>' % y)
y -= 30
rows = [("pa_SYR", [("btn_syria", "More troops (2)", "Syria +1 (Bekaa strength). US Pressure -1; Stability -1 once Syria reaches 3. 1 action, 2 Funds."),
                    ("btn_sam", "SAMs (2)", "Needs Syria 3+. Israeli Air Superiority -1. 1 action, 2 Funds.")]),
        ("pa_PLO", [("btn_plo", "Evacuation deal", "Only after Habib's mission, with Israel at Khalde or Beirut. The PLO leaves (bonus lost); peacekeepers protect Beirut for 3 turns; US +2, Stability +1, Israeli Morale +1. 1 action.")]),
        ("pa_US", [("btn_appeal", "Appeal (1)", "US Pressure +1 (it falls by 1 every upkeep). At 5 Israel loses an action, at 8 another and Beirut is protected, at 10 Israel loses Morale each turn. 1 action, 1 Fund.")]),
        ("pa_IRN", [("btn_iran", "Accept Iran", "Needs the Revolutionary Guards event. Iran +1: +1 Fund a turn and +1 to raids; Stability -1, US Pressure -1. 1 action.")])]
for tid, btns in rows:
    A('<Text id="%s" rectAlignment="UpperLeft" offsetXY="12 %d" width="300" height="30" alignment="MiddleLeft" fontSize="13">-</Text>' % (tid, y))
    x = 316
    w = 232 if len(btns) == 1 else 113
    for bid, lab, tip in btns:
        A('<Button id="%s" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="%d %d" width="%d" height="28" tooltip="%s">%s</Button>' % (bid, x, y, w, tip, lab))
        x += w + 6
    y -= 34
y -= 6
A('<Text class="h" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="26">HOME FRONT</Text>' % y)
y -= 30
for k, (bid, lab, tip) in enumerate([("btn_rally", "Rally (2 Funds)", "Lebanese Morale +1. Once a turn. 1 action, 2 Funds."),
                                      ("btn_tax", "Emergency taxes", "Funds +3, Stability -1. Once a turn. No action needed."),
                                      ("btn_raid", "Resistance raid", "From November 1982, with Resistance 1+, while Israel holds Lebanese soil. d6 + Resistance + Iran (+1 if Amal is loyal): 7+ = 1 Israeli casualty, 10+ = 2. Every 5 casualties cost Israel 1 Morale. 1 action.")]):
    A('<Button id="%s" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="%d %d" width="174" height="30" tooltip="%s">%s</Button>' % (bid, 12 + k * 180, y, tip, lab))
y -= 50
A('<Button id="endBtn" onClick="uiClick" rectAlignment="UpperCenter" offsetXY="0 %d" width="300" height="46" fontSize="18" fontStyle="Bold" colors="#7A1E1E|#A02828|#5A1414|#333333">END TURN</Button>' % y)
A('</Panel>')
print("main panel used to y =", y - 46)

A('''<Panel id="logPanel" active="false" rectAlignment="LowerLeft" offsetXY="8 8" width="640" height="300" color="#0A100CDD" outline="#1C6B37" outlineSize="2 2">
    <Text class="h" rectAlignment="UpperLeft" offsetXY="10 -4" width="600" height="24">WAR LOG (full record: Notebook, Cedars - Chronicle)</Text>
    <Text id="logText" rectAlignment="UpperLeft" offsetXY="10 -30" width="620" height="264" alignment="LowerLeft" fontSize="12" color="#D8D4C8">-</Text>
</Panel>''')
A('''<Panel id="evPanel" active="false" rectAlignment="MiddleCenter" offsetXY="-140 0" width="680" height="460" color="#0B110DF6" outline="#B08A2E" outlineSize="3 3">
    <Text id="evTitle" rectAlignment="UpperCenter" offsetXY="0 -14" width="640" height="40" fontSize="26" fontStyle="Bold" color="#E8C766" alignment="MiddleCenter">Event</Text>
    <Text id="evDate" rectAlignment="UpperCenter" offsetXY="0 -52" width="640" height="24" fontSize="14" fontStyle="Italic" color="#B9B5A8" alignment="MiddleCenter">date</Text>
    <Text id="evText" rectAlignment="UpperCenter" offsetXY="0 -84" width="620" height="290" fontSize="15" alignment="UpperLeft">text</Text>
    <Button id="evOpt1" onClick="uiClick" rectAlignment="LowerLeft" offsetXY="24 18" width="300" height="48" fontSize="15" tooltipPosition="Above">Option 1</Button>
    <Button id="evOpt2" onClick="uiClick" rectAlignment="LowerRight" offsetXY="-24 18" width="300" height="48" fontSize="15" tooltipPosition="Above">Option 2</Button>
    <Button id="evOk" onClick="uiClick" rectAlignment="LowerCenter" offsetXY="0 18" width="240" height="48" fontSize="16" fontStyle="Bold">Continue</Button>
</Panel>''')
A('''<Panel id="setupPanel" rectAlignment="MiddleCenter" offsetXY="0 30" width="780" height="540" color="#0A100CF4" outline="#1C6B37" outlineSize="3 3">
    <Text rectAlignment="UpperCenter" offsetXY="0 -16" width="760" height="50" fontSize="34" fontStyle="Bold" color="#8FD19E" alignment="MiddleCenter">CEDARS UNDER FIRE</Text>
    <Text rectAlignment="UpperCenter" offsetXY="0 -62" width="740" height="28" fontSize="16" fontStyle="Italic" alignment="MiddleCenter">Lebanon against Israel, June 1982 - June 1985</Text>
    <Text rectAlignment="UpperCenter" offsetXY="0 -100" width="720" height="150" fontSize="14" alignment="UpperLeft">You lead Lebanon: its army, its militias and its uneasy patrons. The computer leads Israel. Hold the three fronts, keep the factions together, and make the occupation cost more than it is worth.

Total victory: take two of Haifa, Safed and Tiberias.   Minor victory: by June 1985 Israel holds no more than the border strip.   Defeat: Israel still holds Lebanese towns beyond it.   Total defeat: Lebanon is reduced to a rump state.</Text>
    <Text class="h" rectAlignment="UpperLeft" offsetXY="30 -262" width="300" height="26">DIFFICULTY</Text>
    <Button id="diff_easy" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="30 -292" width="230" height="50" tooltip="Israel -1 attack and defence, Israeli Morale 9; you start with 8 Funds and get +1 action every turn.">Easy</Button>
    <Button id="diff_normal" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="275 -292" width="230" height="50">Normal</Button>
    <Button id="diff_hard" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="520 -292" width="230" height="50" tooltip="Israel +1 attack; you start with 5 Funds.">Hard</Button>
    <Button id="startBtn" onClick="uiClick" rectAlignment="UpperCenter" offsetXY="0 -370" width="320" height="58" fontSize="22" fontStyle="Bold" colors="#1C6B37|#2A8A4A|#14502A|#333333">START THE WAR</Button>
    <Text rectAlignment="LowerCenter" offsetXY="0 52" width="740" height="40" fontSize="12" color="#9A968A" alignment="MiddleCenter">Rules: Notebook (top menu), tab Cedars - Rules. If the map shows upside down, press Flip board. The board builds itself in a few seconds.</Text>
    <Button id="flipBtn" onClick="uiClick" rectAlignment="LowerLeft" offsetXY="14 12" width="140" height="28" fontSize="12">Flip board</Button>
    <Button id="rebuildBtn" onClick="uiClick" rectAlignment="LowerRight" offsetXY="-14 12" width="140" height="28" fontSize="12">Rebuild board</Button>
</Panel>''')
A('''<Panel id="overPanel" active="false" rectAlignment="MiddleCenter" offsetXY="-140 0" width="620" height="320" color="#0B110DF6" outline="#B08A2E" outlineSize="3 3">
    <Text id="overTitle" rectAlignment="UpperCenter" offsetXY="0 -20" width="580" height="50" fontSize="34" fontStyle="Bold" color="#E8C766" alignment="MiddleCenter">RESULT</Text>
    <Text id="overText" rectAlignment="UpperCenter" offsetXY="0 -80" width="560" height="160" fontSize="16" alignment="UpperCenter">text</Text>
    <Button id="overClose" onClick="uiClick" rectAlignment="LowerLeft" offsetXY="24 18" width="250" height="44">Look at the board</Button>
    <Button id="newBtn" onClick="uiClick" rectAlignment="LowerRight" offsetXY="-24 18" width="250" height="44">New game</Button>
</Panel>''')
xml = "\n".join(X)
open(os.path.join(OUT, "global.xml"), "w").write(xml)

# ------------------------------------------------------------------ save
save = {
    "SaveName": "Cedars Under Fire", "EpochTime": 1797814800, "Date": "12/21/2026 2:00:00 AM", "VersionNumber": "v13.2.2",
    "GameMode": "Cedars Under Fire", "GameType": "Game", "GameComplexity": "Medium Complexity", "PlayingTime": [60, 120],
    "PlayerCounts": [1, 1], "Tags": ["Wargame", "Solo", "Historical"], "Gravity": 0.5, "PlayArea": 0.6,
    "Table": "Table_None", "Sky": "Sky_Museum",
    "Note": "Cedars Under Fire - you lead Lebanon, the computer leads Israel (June 1982 - June 1985). Rules: Notebook, tab Cedars - Rules.",
    "Rules": "", "XmlUI": xml, "LuaScript": engine, "LuaScriptState": "", "ObjectStates": [], "TabStates": {},
    "DecalPallet": [], "SnapPoints": [], "ComponentTags": {"labels": []},
    "Hands": {"Enable": False, "DisableUnused": False, "Hiding": 0},
}
json.dump(save, open(os.path.join(OUT, "Cedars Under Fire.json"), "w"), indent=1)
print("save written")
