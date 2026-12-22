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
    d = {k: f[k] for k in ("id", "name", "short", "start", "gold")}
    d["spaces"] = [{"name": n, "flags": fl} for n, _, _, fl in f["spaces"]]
    fronts.append(d)
gen = "\n".join([
    "FRONTS = " + lua(fronts),
    "TRACKS = " + lua([list(t) for t in TRACKS]),
    "COORDS = " + lua({k: coords[k] for k in ("fronts", "tracks", "factions", "eras")}),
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
A('<Panel id="mainPanel" active="false" rectAlignment="UpperRight" offsetXY="-8 -50" width="560" height="900" color="#0A100CEE" outline="#1C6B37" outlineSize="2 2">')
y = -8
A('<Text class="h" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="26">COMMAND</Text>' % y)
y -= 28
A('<Text id="curCard" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="24" alignment="MiddleLeft">No card drawn yet</Text>' % y)
A('<Text id="curInit" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="22" alignment="MiddleLeft" fontSize="12" color="#B9B5A8">-</Text>' % (y - 24))
y -= 54
A('<Button id="drawBtn" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="12 %d" width="262" height="40" fontSize="17" fontStyle="Bold" colors="#1C6B37|#2A8A4A|#14502A|#333333" tooltip="Draw the next event card. Its effects happen, then Israel rolls initiative, then you spend the card\'s actions.">DRAW CARD</Button>' % y)
A('<Button id="endBtn" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="286 %d" width="262" height="40" fontSize="17" fontStyle="Bold" colors="#7A1E1E|#A02828|#5A1414|#333333" tooltip="Finish this card. Upkeep: pay the army, occupation cost, revolts.">END TURN</Button>' % y)
y -= 52
A('<Text class="h" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="26">ROADS TO BEIRUT</Text>' % y)
y -= 28
for f in FRONTS:
    i = f["id"]
    A('<Text id="fr_%s" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="24" alignment="MiddleLeft" fontSize="14">%s</Text>' % (i, y, f["name"]))
    A('<Text id="fi_%s" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="22" alignment="MiddleLeft" fontSize="11" color="#B9B5A8">-</Text>' % (i, y - 23))
    A('<Button id="off_%s" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="12 %d" width="220" height="28" tooltip="d6 + your modifiers must beat the Israeli strength (a 1 always fails, and costs 1 Morale). Success pushes the army back one space. 1 action.">Offensive</Button>' % (i, y - 48))
    A('<Button id="brig_%s" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="240 %d" width="220" height="28" tooltip="Place a Syrian brigade on this road: +1 to offensives here, and it cancels the next Israeli advance (then it is spent). Syrian Dependency +1. 1 action.">Syrian brigade</Button>' % (i, y - 48))
    y -= 84
y -= 4
A('<Text class="h" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="26">FACTIONS (hover for effects; 5 = revolt)</Text>' % y)
y -= 28
for fid, name in FACTIONS:
    A('<Text id="fa_%s" rectAlignment="UpperLeft" offsetXY="12 %d" width="300" height="28" alignment="MiddleLeft" fontSize="13">%s</Text>' % (fid, y, name))
    A('<Button id="con_%s" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="316 %d" width="114" height="26" fontSize="12" tooltip="Unrest -1. 1 action, 1 Fund. Concessions to the Lebanese Forces may anger another community (1-2 on a die); concessions to the others may anger the Lebanese Forces (1 on a die).">Concede (1)</Button>' % (fid, y))
    A('<Button id="rep_%s" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="436 %d" width="112" height="26" fontSize="12" tooltip="Unrest -2, but Morale -1, and Lebanese Army unrest +1 (unless you repress the army itself). 1 action.">Repress</Button>' % (fid, y))
    y -= 31
y -= 6
A('<Text class="h" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="26">DIPLOMACY AND HOME FRONT</Text>' % y)
y -= 30
for k, (bid, lab, tip) in enumerate([("btn_appeal", "Appeal to US (1)", "US Pressure +1. At 4 or more Israel will not storm Beirut. Once per card. 1 action, 1 Fund."),
                                      ("btn_loans", "Gulf loans", "Funds +2. Once per card. 1 action."),
                                      ("btn_rally", "Rally (1)", "Morale +1. Once per card. 1 action, 1 Fund."),
                                      ("btn_evac", "PLO evacuation", "After Habib's mission, with the Coastal army at Damour or Khalde: the PLO leaves (you lose its +1), peacekeepers protect Beirut for 4 cards, US Pressure +2, Murabitun/LNM unrest +1. 1 action.")]):
    A('<Button id="%s" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="%d %d" width="130" height="30" fontSize="12" tooltip="%s">%s</Button>' % (bid, 12 + k * 134, y, tip, lab))
y -= 36
A('<Text id="ploText" rectAlignment="UpperLeft" offsetXY="12 %d" width="540" height="22" alignment="MiddleLeft" fontSize="12" color="#B9B5A8">-</Text>' % y)
A('</Panel>')
print("main panel used to y =", y - 22)

A('''<Panel id="logPanel" active="false" rectAlignment="LowerLeft" offsetXY="8 8" width="640" height="300" color="#0A100CDD" outline="#1C6B37" outlineSize="2 2">
    <Text class="h" rectAlignment="UpperLeft" offsetXY="10 -4" width="600" height="24">WAR LOG (full record: Notebook, Cedars - Chronicle)</Text>
    <Text id="logText" rectAlignment="UpperLeft" offsetXY="10 -30" width="620" height="264" alignment="LowerLeft" fontSize="12" color="#D8D4C8">-</Text>
</Panel>''')
A('''<Panel id="cardPanel" active="false" rectAlignment="MiddleCenter" offsetXY="-140 0" width="680" height="500" color="#F1E9D6F8" outline="#7A1E1E" outlineSize="4 4">
    <Text id="cTitle" rectAlignment="UpperCenter" offsetXY="0 -14" width="640" height="40" fontSize="26" fontStyle="Bold" color="#1C4E2C" alignment="MiddleCenter">Card</Text>
    <Text id="cDate" rectAlignment="UpperCenter" offsetXY="0 -52" width="640" height="24" fontSize="14" fontStyle="Italic" color="#5A4A38" alignment="MiddleCenter">date</Text>
    <Text id="cText" rectAlignment="UpperCenter" offsetXY="0 -84" width="620" height="330" fontSize="15" color="#2A2018" alignment="UpperLeft">text</Text>
    <Button id="cOpt1" onClick="uiClick" rectAlignment="LowerLeft" offsetXY="24 18" width="300" height="48" fontSize="15">Option 1</Button>
    <Button id="cOpt2" onClick="uiClick" rectAlignment="LowerRight" offsetXY="-24 18" width="300" height="48" fontSize="15">Option 2</Button>
    <Button id="cOk" onClick="uiClick" rectAlignment="LowerCenter" offsetXY="0 18" width="260" height="48" fontSize="16" fontStyle="Bold">Spend your actions</Button>
</Panel>''')
A('''<Panel id="setupPanel" rectAlignment="MiddleCenter" offsetXY="0 30" width="780" height="540" color="#0A100CF4" outline="#1C6B37" outlineSize="3 3">
    <Text rectAlignment="UpperCenter" offsetXY="0 -16" width="760" height="50" fontSize="34" fontStyle="Bold" color="#8FD19E" alignment="MiddleCenter">CEDARS UNDER FIRE</Text>
    <Text rectAlignment="UpperCenter" offsetXY="0 -62" width="740" height="28" fontSize="16" fontStyle="Italic" alignment="MiddleCenter">Lebanon against Israel, June 1982 - June 1985</Text>
    <Text rectAlignment="UpperCenter" offsetXY="0 -100" width="720" height="150" fontSize="14" alignment="UpperLeft">You defend Lebanon alone. An event deck drives the war: three Israeli armies come down the roads to Beirut, and each card gives you a few actions to push them back, call on Syria, and keep the factions from revolt.

Total victory: take two of Haifa, Safed and Tiberias.   Minor victory: reach June 1985 with every Israeli army back at its border strip.   Defeat: Israel still holds more, or Lebanon becomes a Syrian protectorate.   Total defeat: Beirut falls or the state collapses.</Text>
    <Text class="h" rectAlignment="UpperLeft" offsetXY="30 -262" width="300" height="26">DIFFICULTY</Text>
    <Button id="diff_easy" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="30 -292" width="230" height="50" tooltip="Israeli armies -1 strength, Israeli Resolve 8, US Pressure 2. You start with Morale 8 and 5 Funds.">Easy</Button>
    <Button id="diff_normal" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="275 -292" width="230" height="50">Normal</Button>
    <Button id="diff_hard" onClick="uiClick" rectAlignment="UpperLeft" offsetXY="520 -292" width="230" height="50" tooltip="Israeli armies +1 strength, Israeli Resolve 10. You start with Morale 6 and 3 Funds.">Hard</Button>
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
    "Note": "Cedars Under Fire - a solitaire game of Lebanon, June 1982 - June 1985. Rules: Notebook, tab Cedars - Rules.",
    "Rules": "", "XmlUI": xml, "LuaScript": engine, "LuaScriptState": "", "ObjectStates": [], "TabStates": {},
    "DecalPallet": [], "SnapPoints": [], "ComponentTags": {"labels": []},
    "Hands": {"Enable": False, "DisableUnused": False, "Hiding": 0},
}
json.dump(save, open(os.path.join(OUT, "Cedars Under Fire.json"), "w"), indent=1)
print("save written")
