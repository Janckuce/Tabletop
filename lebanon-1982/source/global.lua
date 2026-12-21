--[[ Cedars Under Fire - Lebanon against Israel, June 1982 - June 1985
     An original solo game for Tabletop Simulator: you lead Lebanon, the AI leads Israel.
     The generated data block (fronts, board coordinates, calendar) is inserted below by build_save.py.
]]

VERSION = 3
ART_BASE = "https://raw.githubusercontent.com/Janckuce/Tabletop/main/lebanon-1982/art/"
FELT_URL = "https://raw.githubusercontent.com/Janckuce/Tabletop/main/felt.jpg"
BOARD_W, BOARD_H = 44, 33          -- table units
BOARD_Y = 1.0
HEADLESS = HEADLESS or false

FRONTS = {{id = "COAST", name = "Coastal Road", short = "Coast", base = 1, sz = 5, border = 6, start = 6, value = 3, spaces = {{name = "BEIRUT", flags = "cap city"}, {name = "Khalde", flags = ""}, {name = "Damour", flags = ""}, {name = "Sidon", flags = "city key"}, {name = "Zahrani", flags = ""}, {name = "Tyre", flags = "city key"}, {name = "Naqoura", flags = "border"}, {name = "Nahariya", flags = ""}, {name = "Acre", flags = "city"}, {name = "HAIFA", flags = "cap city"}}}, {id = "MOUNT", name = "Mountain Road", short = "Mountain", base = 2, sz = 4, border = 6, start = 4, value = 2, spaces = {{name = "ALEY", flags = "cap mtn"}, {name = "Beiteddine", flags = "mtn"}, {name = "Jezzine", flags = "mtn key"}, {name = "Nabatieh", flags = ""}, {name = "Beaufort", flags = "mtn key"}, {name = "Marjayoun", flags = ""}, {name = "Metula", flags = "border"}, {name = "Kiryat Shmona", flags = ""}, {name = "Hula Valley", flags = ""}, {name = "SAFED", flags = "cap city mtn"}}}, {id = "BEKAA", name = "Bekaa Valley", short = "Bekaa", base = 2, sz = 4, border = 5, start = 4, value = 2, spaces = {{name = "CHTAURA", flags = "cap"}, {name = "Joub Jannine", flags = ""}, {name = "Rashaya", flags = "mtn"}, {name = "Hasbaya", flags = "mtn"}, {name = "Shebaa", flags = "mtn"}, {name = "Majdal Shams", flags = "border mtn"}, {name = "Banias", flags = ""}, {name = "Katzrin", flags = ""}, {name = "TIBERIAS", flags = "cap city"}}}}
TURNS = {"6 Jun 1982", "13 Jun 1982", "20 Jun 1982", "27 Jun 1982", "4 Jul 1982", "11 Jul 1982", "18 Jul 1982", "25 Jul 1982", "1 Aug 1982", "8 Aug 1982", "15 Aug 1982", "22 Aug 1982", "29 Aug 1982", "5 Sep 1982", "12 Sep 1982", "19 Sep 1982", "26 Sep 1982", "Nov-Dec 1982", "Jan-Feb 1983", "Mar-Apr 1983", "May-Jun 1983", "Jul-Aug 1983", "Sep-Oct 1983", "Nov-Dec 1983", "Jan-Feb 1984", "Mar-Apr 1984", "May-Jun 1984", "Jul-Aug 1984", "Sep-Oct 1984", "Nov-Dec 1984", "Jan-Feb 1985", "Mar-Apr 1985", "May-Jun 1985"}
PHASE2_TURN = 18
TRACKS = {{"LMOR", "Lebanese Morale", 0, 10}, {"STAB", "Stability", 0, 10}, {"FUND", "Funds", 0, 15}, {"IMOR", "Israeli Morale", 0, 10}, {"AIR", "Israeli Air Superiority", 0, 6}, {"US", "US Pressure on Israel", 0, 10}}
PATRONS = {{"SYR", "Syria", 0, 4}, {"PLO", "PLO in Lebanon", 0, 4}, {"IRN", "Iran", 0, 2}, {"RES", "Resistance", 0, 3}}
COORDS = {fronts = {COAST = {{0.26156, 0.29565}, {0.25663, 0.35509}, {0.2484, 0.39455}, {0.22208, 0.4682}, {0.21221, 0.51028}, {0.16319, 0.6197}, {0.14443, 0.70072}, {0.12996, 0.75964}, {0.12502, 0.8012}, {0.09541, 0.86801}}, MOUNT = {{0.29611, 0.33879}, {0.28953, 0.39718}, {0.29117, 0.47767}, {0.25794, 0.56394}, {0.27308, 0.59182}, {0.29348, 0.57341}, {0.28887, 0.61655}, {0.28624, 0.6539}, {0.2994, 0.71808}, {0.26189, 0.78121}}, BEKAA = {{0.37836, 0.33405}, {0.35533, 0.43137}, {0.37606, 0.49976}, {0.32407, 0.55342}, {0.34052, 0.57867}, {0.35204, 0.62181}, {0.32703, 0.63233}, {0.32572, 0.76805}, {0.27341, 0.87064}}}, tracks = {LMOR = {{0.71045, 0.04264}, {0.73486, 0.04264}, {0.75928, 0.04264}, {0.78369, 0.04264}, {0.80811, 0.04264}, {0.83252, 0.04264}, {0.85693, 0.04264}, {0.88135, 0.04264}, {0.90576, 0.04264}, {0.93018, 0.04264}, {0.95459, 0.04264}}, STAB = {{0.71045, 0.09277}, {0.73486, 0.09277}, {0.75928, 0.09277}, {0.78369, 0.09277}, {0.80811, 0.09277}, {0.83252, 0.09277}, {0.85693, 0.09277}, {0.88135, 0.09277}, {0.90576, 0.09277}, {0.93018, 0.09277}, {0.95459, 0.09277}}, FUND = {{0.71045, 0.1429}, {0.73486, 0.1429}, {0.75928, 0.1429}, {0.78369, 0.1429}, {0.80811, 0.1429}, {0.83252, 0.1429}, {0.85693, 0.1429}, {0.88135, 0.1429}, {0.71045, 0.1696}, {0.73486, 0.1696}, {0.75928, 0.1696}, {0.78369, 0.1696}, {0.80811, 0.1696}, {0.83252, 0.1696}, {0.85693, 0.1696}, {0.88135, 0.1696}}, IMOR = {{0.71045, 0.21973}, {0.73486, 0.21973}, {0.75928, 0.21973}, {0.78369, 0.21973}, {0.80811, 0.21973}, {0.83252, 0.21973}, {0.85693, 0.21973}, {0.88135, 0.21973}, {0.90576, 0.21973}, {0.93018, 0.21973}, {0.95459, 0.21973}}, AIR = {{0.71045, 0.26986}, {0.73486, 0.26986}, {0.75928, 0.26986}, {0.78369, 0.26986}, {0.80811, 0.26986}, {0.83252, 0.26986}, {0.85693, 0.26986}}, US = {{0.71045, 0.31999}, {0.73486, 0.31999}, {0.75928, 0.31999}, {0.78369, 0.31999}, {0.80811, 0.31999}, {0.83252, 0.31999}, {0.85693, 0.31999}, {0.88135, 0.31999}, {0.90576, 0.31999}, {0.93018, 0.31999}, {0.95459, 0.31999}}}, patrons = {SYR = {{0.71045, 0.38639}, {0.73486, 0.38639}, {0.75928, 0.38639}, {0.78369, 0.38639}, {0.80811, 0.38639}}, PLO = {{0.71045, 0.43652}, {0.73486, 0.43652}, {0.75928, 0.43652}, {0.78369, 0.43652}, {0.80811, 0.43652}}, IRN = {{0.71045, 0.48665}, {0.73486, 0.48665}, {0.75928, 0.48665}}, RES = {{0.71045, 0.53678}, {0.73486, 0.53678}, {0.75928, 0.53678}, {0.78369, 0.53678}}}, factions = {LAF = {{0.71045, 0.60319}, {0.73486, 0.60319}, {0.75928, 0.60319}, {0.78369, 0.60319}}, LF = {{0.71045, 0.65332}, {0.73486, 0.65332}, {0.75928, 0.65332}, {0.78369, 0.65332}}, PSP = {{0.71045, 0.70345}, {0.73486, 0.70345}, {0.75928, 0.70345}, {0.78369, 0.70345}}, AMAL = {{0.71045, 0.75358}, {0.73486, 0.75358}, {0.75928, 0.75358}, {0.78369, 0.75358}}, LNM = {{0.71045, 0.80371}, {0.73486, 0.80371}, {0.75928, 0.80371}, {0.78369, 0.80371}}}, turns = {{0.71051, 0.85352}, {0.73505, 0.85352}, {0.75958, 0.85352}, {0.78412, 0.85352}, {0.80865, 0.85352}, {0.83319, 0.85352}, {0.85773, 0.85352}, {0.88226, 0.85352}, {0.9068, 0.85352}, {0.93134, 0.85352}, {0.95587, 0.85352}, {0.98041, 0.85352}, {0.71051, 0.87891}, {0.73505, 0.87891}, {0.75958, 0.87891}, {0.78412, 0.87891}, {0.80865, 0.87891}, {0.83319, 0.87891}, {0.85773, 0.87891}, {0.88226, 0.87891}, {0.9068, 0.87891}, {0.93134, 0.87891}, {0.95587, 0.87891}, {0.98041, 0.87891}, {0.71051, 0.9043}, {0.73505, 0.9043}, {0.75958, 0.9043}, {0.78412, 0.9043}, {0.80865, 0.9043}, {0.83319, 0.9043}, {0.85773, 0.9043}, {0.88226, 0.9043}, {0.9068, 0.9043}}}
RULES_TEXT = [==[CEDARS UNDER FIRE - Lebanon against Israel, June 1982 - June 1985
An original solo game. You lead Lebanon; the computer leads Israel.

1. HOW TO WIN
Difficulty: Easy gives Israel -1 attack and defence, Israeli Morale 9, you 8 Funds and +1 action a turn. Normal: Israeli Morale 10, 6 Funds. Hard: Israel +1 attack, 5 Funds.
The game lasts 33 turns: weekly turns from 6 June to 26 September 1982, then two-month turns to June 1985.
- TOTAL VICTORY (Israel reduced to a rump state): at any moment you hold two of Haifa, Safed and Tiberias.
- MINOR VICTORY (stalemate): at the end, every front line is at its gold ring or closer to Israel.
If Israeli Morale reaches 0, Israel's government falls: the IDF withdraws to the international border on every front, Israeli fortifications are removed and Israeli Morale resets to 3. The war goes on.
- DEFEAT (occupation): at the end, Israel's line is still deeper than the gold ring on at least one front.
- TOTAL DEFEAT (Lebanon reduced to a rump state): at once if Lebanese Morale reaches 0 or all three heartlands fall; or at the end if Beirut has fallen and either another heartland has fallen or Stability is 2 or less.

2. THE FRONTS
There are three fronts: the Coastal Road (Beirut to Haifa), the Mountain Road (Aley to Safed) and the Bekaa Valley (Chtaura to Tiberias). Each is a tug of war. Its marker sits on the contested space; Lebanon holds the spaces below it, Israel the spaces above it.
- Squares at the ends are heartlands. If the attacker wins while the line is on an end square, that heartland falls.
  Beirut falls: Lebanese Morale -3, Stability -1. Aley falls: Morale -1, Stability -1 (the Beirut-Damascus highway is cut). Chtaura falls: Morale -1, Syria -1. Each fall gives Israel +1 Morale.
  A Lebanese end square in Israeli hands can be retaken by attacking.
- Beirut is BESIEGED while the Coastal line is on Beirut (Morale -1 when it happens, -1 more every third turn of the siege).
- Key spaces: Lebanon loses 1 Morale when Israel takes one, and regains it when it is won back.
- Crossing into Israel on a front for the first time: Lebanese Morale +1, Israeli Morale -1. Taking an Israeli end square: Israeli Morale -2.

3. COMBAT
Attacker rolls d6 + attack strength, defender rolls d6 + defence strength. The attacker wins only if strictly higher; then the line moves one space towards the defender. The panel shows every chance as a percentage.
Israeli attack: 4 (3 from November 1982) + a third of its Air Superiority (rounded down: +1 at 3, +2 at 6) + difficulty; +1 on Coast and Mountain if the Lebanese Forces have defected (loyalty 0); -1 if Israeli Morale is 3 or less.
Lebanese defence: front base (Coast 1, Mountain 2, Bekaa 2) + fortifications + terrain + faction and patron bonuses; -1 if Lebanese Morale is 2 or less; -1 if Stability is 0.
Lebanese attack: 1 + bonuses + Resistance (up to +2, from November 1982, only while Israel holds Lebanese soil on that front); -1 when attacking from the border into Israel; -1 if Israeli Air is 5+; -1 if Lebanese Morale is 3 or less.
Israeli defence: 2 + fortifications + terrain (-1 on Easy); +1 at the border or inside Israel; +1 if Air is 4+; -1 if Israeli Morale is 3 or less.
Terrain: Mountain space +1 to whichever side defends. City +1 to its owner's defender (Beirut +3). End squares +1 to their owner's defender. The PLO adds +1 more in Beirut while any of it remains.
Fortifications: up to +2 per side per front. Each Israeli attack on a front removes one Lebanese fortification. A successful Lebanese attack removes one Israeli fortification.
Casualties: every failed Israeli attack and every successful Lebanese attack costs Israel 1 casualty. Every 4 casualties cost Israel 1 Morale (every 5 from November 1982).

4. TURN SEQUENCE
a) Events: dated historical events happen on their turn; on other turns there is a 65% chance of a random event. Some events let you choose.
b) Israel's turn: the computer spends its actions (4 a turn to September 1982, then 3; -1 at US Pressure 5+, -1 more at 8+, -1 if Israeli Morale is 3 or less).
c) Your turn: spend your actions (2, or 3 on Easy; +1 if the Lebanese Army is loyal at 2+, +1 if Stability is 7+), then press END TURN.
d) Upkeep: income, siege, occupation, casualties, instability.

5. YOUR ACTIONS
- Attack a front (1 action).
- Fortify a front (1 action, 1 Fund): +1 defence, up to +2.
- Negotiate with a faction (1 action, 2 Funds, once per faction per turn): loyalty +1.
- More Syrian troops (1 action, 2 Funds, once a turn): Syria +1, US Pressure -1; Stability -1 when Syria reaches 3 or more.
- Syrian SAMs (1 action, 2 Funds, once a turn, needs Syria 3+): Israeli Air -1.
- Appeal to Washington (1 action, 1 Fund, once a turn): US Pressure +1.
- PLO evacuation deal (1 action; after Habib's mission, while the Coastal line is at Khalde or Beirut): the PLO leaves (its bonus is lost), peacekeepers protect Beirut for 3 turns, US Pressure +2, Stability +1, Israeli Morale +1.
- Accept Iranian support (1 action, once a turn, after the Revolutionary Guards event): Iran +1 (+1 Fund a turn, +1 to raids), Stability -1, US Pressure -1.
- Rally (1 action, 2 Funds, once a turn): Lebanese Morale +1.
- Emergency taxes (no action, once a turn): Funds +3, Stability -1.
- Resistance raid (1 action; from November 1982, with Resistance 1+, while Israel holds Lebanese soil): d6 + Resistance + Iran (+1 if Amal is at 2+): 7+ = 1 casualty, 10+ = 2.

6. FACTIONS (loyalty 0-3)
- Lebanese Army: 2+ gives +1 action; 3 gives +1 defence when a line is at a front's last two Lebanese spaces (0 or 1).
- Lebanese Forces: 2+ gives +1 Coastal defence at Damour, Khalde and Beirut. At 0 they fight beside the IDF: Israel +1 attack on Coast and Mountain.
- Druze PSP: 2+ gives +1 attack and defence on the Mountain Road; 3 gives another +1 defence there.
- Amal: 2+ gives +1 attack and defence on Coast and Mountain at Sidon/Nabatieh and further south, and +1 to raids.
- Murabitun / LNM: 2+ gives +1 Coastal defence at Damour, Khalde and Beirut.
Any of the Army, PSP, Amal or Murabitun at 0 costs 1 Stability in upkeep. While Stability is 2 or less, a random faction loses 1 loyalty each upkeep.

7. PATRONS AND TRACKS
- Syria (0-4): Bekaa attack and defence + (Syria - 1); at 0, Bekaa defence -1. At 3+, Mountain defence +1.
- PLO (0-4): at 2+, +1 attack and defence on Coast and Mountain.
- US Pressure (0-10): 5+ Israel -1 action; 8+ another -1 and Beirut cannot be attacked; 10 Israel -1 Morale each upkeep. Every Israeli attack on Khalde or Beirut adds 1 (an assault on Beirut itself adds 2). US Pressure falls by 1 in every upkeep.
- Israeli Air Superiority (0-6): +1 to every Israeli attack at 3+, +2 at 6. 4+ gives Israel +1 defence; 5+ gives Lebanese attacks -1. Israel can raise it by air strikes.
- Iran (0-2) and Resistance (0-3) unlock through events.
- Beirut is also protected while peacekeepers are there (the evacuation deal, or the Multinational Force from September 1982 to February 1984) and on the turn of Reagan's call.

8. UPKEEP
If Israel took no ground during its turn, Lebanese Morale +1 (up to 8).
Funds +2, +1 if the port of Beirut is open (Coastal line beyond Beirut), +1 per Iran level, +1 if Stability is 6+ (maximum 15).
From November 1982 the occupation costs Israel 1 Morale a turn if its lines are, in total, 8 or more spaces deeper than the gold rings (5 on Easy, 9 on Hard), and 2 Morale if 4 more than that.
From November 1982, if Israel holds 4 or fewer spaces beyond the gold rings in total, Israeli Morale +1 (up to 8).
Israeli fortifications may be withdrawn (30% each). The Bekaa ceasefire and peacekeeper timers count down.

9. HOW ISRAEL PLAYS
In 1982 the IDF attacks where its chance times the value of the objective is best (Beirut first), and calls air strikes when its odds are poor. From November 1982 it presses only good attacks while its Morale and US patience last, fortifies against your strongest front, and pulls back towards the security zone when the occupation becomes too costly. When the occupation becomes too costly (Morale 5 or less with lines 8 or more spaces beyond the gold rings) it pulls back towards them. If its Morale falls to 2 or less it withdraws step by step. The January 1985 cabinet vote can order a withdrawal to the gold rings.

10. TIPS
- The first weeks decide the siege of Beirut. Fortify the coast and get the Lebanese Forces and Murabitun loyal before Israel reaches Damour.
- Every attack on Beirut raises US Pressure. A long siege can paralyse the IDF, but costs you Morale.
- Syria is strong in the Bekaa, but every extra brigade costs you American goodwill and, past 3, Stability.
- From late 1982 the war becomes one of attrition: raids and occupation costs drain Israeli Morale.
- Total victory is meant to be very hard.

Historical note: the events and places are real, the numbers are a game abstraction. The game takes no side on the politics of the war; it models the pressures each government faced.
]==]

FACTION_INFO = {
    LAF = {name = "Lebanese Army", eff = "2+: +1 action point. 3: +1 defence when a front is at its last two spaces."},
    LF = {name = "Lebanese Forces", eff = "2+: +1 Coastal defence near Beirut. At 0 they fight beside the IDF: Israel +1 attack on Coast and Mountain."},
    PSP = {name = "Druze PSP", eff = "2+: +1 attack and defence on the Mountain Road. 3: another +1 defence there."},
    AMAL = {name = "Amal", eff = "2+: +1 attack and defence on Coast and Mountain south of Sidon/Nabatieh, +1 to raids."},
    LNM = {name = "Murabitun / LNM", eff = "2+: +1 Coastal defence in and near West Beirut."},
}
FACTION_ORDER = {"LAF", "LF", "PSP", "AMAL", "LNM"}
RESULT_TEXT = {
    rump_leb = {"TOTAL DEFEAT", "Lebanon is reduced to a rump state. Beirut is in Israeli hands and the government has lost control of the country."},
    collapse = {"TOTAL DEFEAT", "The coalition has collapsed. Lebanon's government can no longer fight, and Israel dictates terms to a rump state."},
    occupied = {"DEFEAT", "Lebanon survives, but Israeli troops still hold Lebanese towns beyond the border strip. The country remains occupied."},
    stalemate = {"MINOR VICTORY", "Stalemate. Israel holds no more than the border strip, and Lebanon's government and capital still stand."},
    rump_isr = {"TOTAL VICTORY", "The war has turned completely. Lebanese and allied forces hold northern Israel, and Israel is left as a rump state."},
}

----------------------------------------------------------------- state
function freshState()
    local s = {
        version = VERSION, stage = "setup", diff = "normal", turn = 1, phase = 1,
        lmor = 8, stab = 5, fund = 6, imor = 8, air = 3, us = 1,
        syr = 3, plo = 3, irn = 0, res = 0,
        fac = {LAF = 2, LF = 1, PSP = 2, AMAL = 1, LNM = 2},
        p = {}, lfort = {}, ifort = {}, lost = {}, crossed = {},
        ap = 0, used = {}, icas = 0, siege = 0, freeze = 0, mnfT = 0, mnf = false, reagan = false,
        habib = false, iranOpen = false, bashir = false, may17 = false, withdraw = false,
        isrBonusAP = 0, raidMalus = 0, firedEv = {}, queue = {}, pending = nil, report = {},
        log = {}, chron = {}, result = nil, built = false, flip = 1, guids = {}, aiLeb = false,
    }
    for _, f in ipairs(FRONTS) do
        s.p[f.id] = f.start; s.lfort[f.id] = 0; s.ifort[f.id] = 0; s.lost[f.id] = {}; s.crossed[f.id] = false
    end
    return s
end

function clamp(v, a, b) if v < a then return a elseif v > b then return b end return v end
function front(id) for _, f in ipairs(FRONTS) do if f.id == id then return f end end end
function has(flags, w) return string.find(" " .. flags .. " ", " " .. w .. " ", 1, true) ~= nil end
function d6() return math.random(1, 6) end
function nsp(f) return #f.spaces end

function log(msg, chron)
    table.insert(S.log, msg)
    while #S.log > 60 do table.remove(S.log, 1) end
    if chron ~= false then table.insert(S.chron, TURNS[math.min(S.turn, #TURNS)] .. ": " .. msg) end
end

function add(key, v, lo, hi)
    S[key] = clamp(S[key] + v, lo or 0, hi or ({lmor = 10, stab = 10, fund = 15, imor = 10, air = 6, us = 10, syr = 4, plo = 4, irn = 2, res = 3})[key] or 99)
end
function addFac(id, v) S.fac[id] = clamp(S.fac[id] + v, 0, 3) end
function diffMod() return ({easy = -1, normal = 0, hard = 1})[S.diff] or 0 end
function lineName(f)
    local p = S.p[f.id]
    if p < 0 then return f.spaces[1].name .. " FALLEN" end
    if p >= nsp(f) then return f.spaces[nsp(f)].name .. " FALLEN" end
    return f.spaces[p + 1].name
end
function sp(f, p) return f.spaces[p + 1] end
function besieged() return S.p.COAST == 0 end
function beirutProtected() return S.mnfT > 0 or S.mnf or S.reagan or S.us >= 8 end
function deep()
    local d = 0
    for _, f in ipairs(FRONTS) do d = d + math.max(0, f.sz - S.p[f.id]) end
    return d
end
function occupiedSoil(f) return S.p[f.id] < f.border end

----------------------------------------------------------------- strengths
function terrainFor(f, defender)
    local p = S.p[f.id]
    if p < 0 or p >= nsp(f) then return 1 end
    local s = sp(f, p)
    local b = 0
    if has(s.flags, "mtn") then b = b + 1 end
    if has(s.flags, "city") then
        local lebSide = p < f.border
        if (defender == "L" and lebSide) or (defender == "I" and not lebSide) then
            b = b + ((s.name == "BEIRUT") and 3 or 1)
        end
    end
    if has(s.flags, "cap") then
        local lebSide = p < f.border
        if (defender == "L" and lebSide) or (defender == "I" and not lebSide) then b = b + 1 end
    end
    return b
end

function isrAtk(f)
    local a = (S.phase == 1) and 4 or 3
    a = a + math.floor(S.air / 3) + diffMod()
    if S.fac.LF == 0 and (f.id == "COAST" or f.id == "MOUNT") then a = a + 1 end
    if S.imor <= 3 then a = a - 1 end
    return a
end

function lebDef(f)
    local p = S.p[f.id]
    local d = f.base + S.lfort[f.id] + terrainFor(f, "L")
    if S.fac.LAF >= 3 and p <= 1 then d = d + 1 end
    if f.id == "COAST" then
        if S.fac.LF >= 2 and p <= 2 then d = d + 1 end
        if S.fac.LNM >= 2 and p <= 2 then d = d + 1 end
    end
    if f.id == "MOUNT" then
        if S.fac.PSP >= 2 then d = d + 1 end
        if S.fac.PSP >= 3 then d = d + 1 end
        if S.syr >= 3 then d = d + 1 end
    end
    if (f.id == "COAST" or f.id == "MOUNT") then
        if S.fac.AMAL >= 2 and p >= 3 then d = d + 1 end
        if S.plo >= 2 then d = d + 1 end
        if f.id == "COAST" and p == 0 and S.plo >= 1 then d = d + 1 end
    end
    if f.id == "BEKAA" then
        if S.syr == 0 then d = d - 1 else d = d + (S.syr - 1) end
    end
    if S.lmor <= 2 then d = d - 1 end
    if S.stab == 0 then d = d - 1 end
    return d
end

function lebAtk(f)
    local p = S.p[f.id]
    local a = 1
    if f.id == "MOUNT" and S.fac.PSP >= 2 then a = a + 1 end
    if (f.id == "COAST" or f.id == "MOUNT") then
        if S.fac.AMAL >= 2 and p >= 3 then a = a + 1 end
        if S.plo >= 2 then a = a + 1 end
    end
    if f.id == "BEKAA" then a = a + math.max(0, S.syr - 1) end
    if S.phase == 2 and occupiedSoil(f) then a = a + math.min(S.res, 2) end
    if p >= f.border then a = a - 1 end
    if S.air >= 5 then a = a - 1 end
    if S.lmor <= 3 then a = a - 1 end
    return a
end

function isrDef(f)
    local p = S.p[f.id]
    local d = 2 + S.ifort[f.id] + terrainFor(f, "I") + math.min(0, diffMod())
    if p >= f.border then d = d + 1 end
    if S.air >= 4 then d = d + 1 end
    if S.imor <= 3 then d = d - 1 end
    return d
end

-- chance that d6 + a beats d6 + d (strictly)
function chance(a, d)
    local w = 0
    for i = 1, 6 do for j = 1, 6 do if i + a > j + d then w = w + 1 end end end
    return w / 36
end
function pct(x) return math.floor(x * 100 + 0.5) .. "%" end

function lebCanAttack(f)
    if S.p[f.id] >= nsp(f) then return false, "Nothing left to take on this front." end
    if f.id == "BEKAA" and S.freeze > 0 then return false, "The Syrian-Israeli ceasefire freezes the Bekaa." end
    return true
end
function isrCanAttack(f)
    if S.p[f.id] < 0 then return false end
    if f.id == "BEKAA" and S.freeze > 0 then return false end
    if f.id == "COAST" and S.p.COAST == 0 and beirutProtected() then return false end
    return true
end

----------------------------------------------------------------- moving the line
function moveLine(f, dir, why)
    local old = S.p[f.id]
    local new = old + dir
    S.p[f.id] = new
    if dir < 0 then
        -- Israel took space `old`
        local s = sp(f, old)
        if s and old < f.border and has(s.flags, "key") then
            add("lmor", -1); S.lost[f.id][tostring(old)] = true
            log("Lebanon loses " .. s.name .. " (Morale -1).")
        end
        if new < 0 then
            if f.id == "COAST" then add("lmor", -3); add("stab", -1); log("BEIRUT HAS FALLEN. Lebanese Morale -3, Stability -1.")
            elseif f.id == "MOUNT" then add("lmor", -1); add("stab", -1); log("Aley falls: the Beirut-Damascus highway is cut. Lebanese Morale -1, Stability -1.")
            else add("lmor", -1); add("syr", -1); log("Chtaura falls: Syrian forces are driven from the Bekaa. Lebanese Morale -1, Syria -1.") end
            add("imor", 1)
        elseif new == 0 and f.id == "COAST" then
            add("lmor", -1); log("Beirut is besieged (Morale -1).")
        end
    else
        -- Lebanon took space `old` (or Israel withdrew from it)
        local s = sp(f, old)
        if old >= 0 and s and S.lost[f.id][tostring(old)] then
            S.lost[f.id][tostring(old)] = nil; add("lmor", 1); log(s.name .. " is back in Lebanese hands (Morale +1).")
        end
        if old == f.border and not S.crossed[f.id] then
            S.crossed[f.id] = true; add("lmor", 1); add("imor", -1)
            log("Lebanese forces cross into Israel on the " .. f.name .. ". Lebanese Morale +1, Israeli Morale -1.")
        end
        if new >= nsp(f) then
            add("imor", -2); log(sp(f, nsp(f) - 1).name .. " falls to Lebanese forces. Israeli Morale -2.")
        end
        if old == -1 and f.id == "COAST" then add("lmor", 2); log("Beirut is liberated (Morale +2).") end
    end
end

function resolveAttack(side, f, extra, say)
    extra = extra or 0
    say = say or log
    local a, d
    if side == "I" then a = isrAtk(f) + extra; d = lebDef(f) else a = lebAtk(f) + extra; d = isrDef(f) end
    local ra, rd = d6(), d6()
    local win = ra + a > rd + d
    local wasNearBeirut = (f.id == "COAST" and S.p.COAST <= 1)
    local storm = (side == "I" and f.id == "COAST" and S.p.COAST == 0)
    local who = (side == "I") and "Israeli" or "Lebanese"
    local target = (S.p[f.id] >= 0 and S.p[f.id] < nsp(f)) and sp(f, S.p[f.id]).name or lineName(f)
    local after = ""
    if win then
        local np = S.p[f.id] + ((side == "I") and -1 or 1)
        if np < 0 then after = sp(f, 0).name .. " falls" elseif np >= nsp(f) then after = sp(f, nsp(f) - 1).name .. " falls" else after = "line now at " .. sp(f, np).name end
    end
    say(who .. " attack at " .. target .. " (" .. f.short .. ", " .. (ra + a) .. " vs " .. (rd + d) .. "): " .. (win and ("won, " .. after) or "repulsed") .. ".")
    if side == "I" then
        if S.lfort[f.id] > 0 then S.lfort[f.id] = S.lfort[f.id] - 1 end
        if win then
            S.isrGained = true
            moveLine(f, -1)
        else
            S.icas = S.icas + 1
            if storm then add("imor", -1); say("The assault on Beirut costs Israel heavily (Israeli Morale -1).") end
        end
        if wasNearBeirut then add("us", storm and 2 or 1) end
    else
        if S.ifort[f.id] > 0 and win then S.ifort[f.id] = S.ifort[f.id] - 1 end
        if win then S.icas = S.icas + 1; moveLine(f, 1) end
    end
    return win, ra + a, rd + d
end

----------------------------------------------------------------- Lebanese actions
function lebAP()
    local ap = (S.diff == "easy") and 3 or 2
    if S.fac.LAF >= 2 then ap = ap + 1 end
    if S.stab >= 7 then ap = ap + 1 end
    return ap
end

ACTIONS = {}
function canDo(name, arg)
    if S.stage ~= "leb" then return false, "It is not Lebanon's turn." end
    local a = ACTIONS[name]
    if a.ap > S.ap then return false, "No action points left." end
    if (a.cost or 0) > S.fund then return false, "Not enough Funds." end
    if a.once and S.used[name .. (arg or "")] then return false, "Already done this turn." end
    if a.check then return a.check(arg) end
    return true
end
function doAction(name, arg)
    local ok, why = canDo(name, arg)
    if not ok then return false, why end
    local a = ACTIONS[name]
    S.ap = S.ap - a.ap
    S.fund = S.fund - (a.cost or 0)
    if a.once then S.used[name .. (arg or "")] = true end
    local msg = a.run(arg)
    checkInstant()
    return true, msg
end

ACTIONS.attack = {ap = 1, check = function(id) return lebCanAttack(front(id)) end,
    run = function(id)
        local f = front(id)
        local win = resolveAttack("L", f)
        return win and ("Success: the " .. f.name .. " line is now at " .. lineName(f) .. ".") or "Your attack was repulsed." 
    end}
ACTIONS.fortify = {ap = 1, cost = 1, check = function(id) if S.lfort[id] >= 2 then return false, "Already fully fortified (+2)." end return true end,
    run = function(id) S.lfort[id] = S.lfort[id] + 1; local m = "Lebanon fortifies the " .. front(id).name .. " (+" .. S.lfort[id] .. ")."; log(m, false); return m end}
ACTIONS.negotiate = {ap = 1, cost = 2, once = true, check = function(id) if S.fac[id] >= 3 then return false, "Already fully loyal." end return true end,
    run = function(id) addFac(id, 1); local m = "Talks with " .. FACTION_INFO[id].name .. ": loyalty " .. S.fac[id] .. "."; log(m); return m end}
ACTIONS.syria = {ap = 1, cost = 2, once = true, check = function() if S.syr >= 4 then return false, "Syria is fully committed." end return true end,
    run = function()
        add("syr", 1); add("us", -1)
        if S.syr >= 3 then add("stab", -1) end
        local m = "Damascus sends more troops: Syria " .. S.syr .. ", US Pressure -1" .. (S.syr >= 3 and ", Stability -1" or "") .. "."
        log(m); return m
    end}
ACTIONS.sam = {ap = 1, cost = 2, once = true, check = function() if S.syr < 3 then return false, "Needs Syria at 3 or more." end if S.air <= 0 then return false, "Israeli air superiority is already 0." end return true end,
    run = function() add("air", -1); local m = "Syrian air-defence batteries move into the Bekaa: Israeli Air -1."; log(m); return m end}
ACTIONS.appeal = {ap = 1, cost = 1, once = true, check = function() if S.us >= 10 then return false, "US pressure is at its maximum." end return true end,
    run = function() add("us", 1); local m = "Appeal to Washington: US Pressure +1."; log(m); return m end}
ACTIONS.plo = {ap = 1, check = function()
        if not S.habib then return false, "Needs Habib's mission (an event)." end
        if S.plo <= 0 then return false, "The PLO has already left." end
        if S.p.COAST > 1 then return false, "Only while Israeli forces are at the gates of Beirut." end
        return true end,
    run = function()
        S.plo = 0; S.mnfT = 3; add("us", 2); add("imor", 1); add("stab", 1)
        local m = "PLO evacuation agreed. A multinational force protects Beirut for 3 turns. US +2, Stability +1, Israeli Morale +1."
        log(m); return m
    end}
ACTIONS.iran = {ap = 1, once = true, check = function()
        if not S.iranOpen then return false, "Needs the Revolutionary Guards event." end
        if S.irn >= 2 then return false, "Iranian support is at its maximum." end
        return true end,
    run = function() add("irn", 1); add("stab", -1); add("us", -1); local m = "Iranian support accepted: Iran " .. S.irn .. ", Stability -1, US Pressure -1."; log(m); return m end}
ACTIONS.rally = {ap = 1, cost = 2, once = true, check = function() if S.lmor >= 10 then return false, "Morale is at its maximum." end return true end,
    run = function() add("lmor", 1); local m = "Lebanon rallies: Morale +1."; log(m, false); return m end}
ACTIONS.tax = {ap = 0, once = true, check = function() if S.stab <= 0 then return false, "Stability is already 0." end return true end,
    run = function() add("fund", 3); add("stab", -1); local m = "Emergency taxes: Funds +3, Stability -1."; log(m, false); return m end}
ACTIONS.raid = {ap = 1, check = function()
        if S.phase ~= 2 or S.res < 1 then return false, "Needs the Resistance (from September 1982)." end
        for _, f in ipairs(FRONTS) do if occupiedSoil(f) then return true end end
        return false, "No Israeli troops on Lebanese soil."
    end,
    run = function()
        local r = d6() + S.res + (S.fac.AMAL >= 2 and 1 or 0) + S.irn - S.raidMalus
        local hits = (r >= 10 and 2) or (r >= 7 and 1) or 0
        S.icas = S.icas + hits
        local m = "Resistance raid (" .. r .. "): " .. (hits > 0 and ("Israeli casualties +" .. hits) or "no effect") .. "."
        log(m, hits > 0); return m
    end}

----------------------------------------------------------------- Israeli AI
function isrAP()
    local ap = (S.phase == 1) and 4 or 3
    ap = ap + S.isrBonusAP
    if S.us >= 5 then ap = ap - 1 end
    if S.us >= 8 then ap = ap - 1 end
    if S.imor <= 3 then ap = ap - 1 end
    return math.max(1, ap)
end

function rep(m) table.insert(S.report, m); log(m) end

function isrMode()
    if S.withdraw or (S.phase == 2 and S.imor <= 2) then return "withdraw" end
    if S.phase == 1 and S.imor >= 4 then return "offensive" end
    if S.phase == 2 and S.imor >= 6 and S.us < 6 then return "pressure" end
    return "hold"
end

function isrValue(f)
    local p = S.p[f.id]
    local v = f.value
    if f.id == "COAST" and p == 0 then v = 4
    elseif p == 0 then v = v * 0.5 end
    if f.id == "BEKAA" and S.syr >= 3 then v = v + 1 end
    if S.phase == 2 and p < f.sz then v = v * 0.6 end
    return v
end

function isrBestAttack(minP)
    local best, bs, bp = nil, 0, 0
    for _, f in ipairs(FRONTS) do
        if isrCanAttack(f) then
            local p = chance(isrAtk(f), lebDef(f))
            local sc = p * isrValue(f)
            local need = minP
            if f.id == "COAST" and S.p.COAST == 0 then need = (S.siege >= 5) and math.max(minP, 0.4) or math.max(minP, 0.5) end
            if p >= need and sc > bs then best, bs, bp = f, sc, p end
        end
    end
    return best, bp
end

function isrThreat()
    local best, bp = nil, -1
    for _, f in ipairs(FRONTS) do
        if S.p[f.id] < nsp(f) and S.ifort[f.id] < 2 then
            local p = chance(lebAtk(f), isrDef(f))
            if f.id == "BEKAA" and S.freeze > 0 then p = 0 end
            if p > bp then best, bp = f, p end
        end
    end
    return best, bp
end

function isrWithdrawOne(target)
    local best, bd = nil, 0
    for _, f in ipairs(FRONTS) do
        local lim = target == "border" and f.border or f.sz
        local d = lim - S.p[f.id]
        if d > bd then best, bd = f, d end
    end
    if not best then return false end
    moveLine(best, 1)
    rep("The IDF pulls back on the " .. best.name .. " to " .. lineName(best) .. ".")
    return true
end

function israelTurn()
    S.report = {}
    S.isrGained = false
    S.pulled = false
    local ap = isrAP()
    S.isrBonusAP = 0
    local mode = isrMode()
    local airDone = false
    rep("Israeli turn (" .. ap .. " actions, " .. mode .. ").")
    local guard = 0
    while ap > 0 and guard < 20 and not S.result do
        guard = guard + 1
        if mode == "withdraw" then
            local target = (S.imor <= 1) and "border" or "sz"
            if not isrWithdrawOne(target) then
                local t, tp = isrThreat()
                if t and tp > 0.3 then S.ifort[t.id] = S.ifort[t.id] + 1; rep("Israel fortifies the " .. t.name .. ".") end
            end
        elseif mode == "offensive" then
            local minP = (S.imor <= 5) and 0.5 or 0.3
            local f, p = isrBestAttack(minP)
            if (not f or p < 0.45) and not airDone and S.air < 6 then
                airDone = true; add("air", 1); rep("Israeli air strikes: Air Superiority " .. S.air .. ".")
            elseif f then
                resolveAttack("I", f, 0, rep)
            else
                local t, tp = isrThreat()
                if t and tp > 0.2 then S.ifort[t.id] = S.ifort[t.id] + 1; rep("Israel fortifies the " .. t.name .. ".")
                else rep("Israel consolidates.") end
            end
        else
            -- pressure / hold
            local f, p = isrBestAttack(0.6)
            local t, tp = isrThreat()
            if S.phase == 2 and S.imor <= 5 and deep() >= 8 then
                isrWithdrawOne("sz")
            elseif mode == "pressure" and f and (not t or p > tp) then
                resolveAttack("I", f, 0, rep)
            elseif t and tp > 0.25 then
                S.ifort[t.id] = S.ifort[t.id] + 1; rep("Israel fortifies the " .. t.name .. ".")
            elseif S.imor <= 3 and deep() >= 5 and not S.pulled then
                S.pulled = true
                isrWithdrawOne("sz")
            elseif not airDone and S.air < 6 then
                airDone = true; add("air", 1); rep("Israeli air strikes: Air Superiority " .. S.air .. ".")
            else
                rep("Israel holds its lines.")
            end
        end
        ap = ap - 1
        checkInstant()
    end
end

----------------------------------------------------------------- Lebanese AI (used for testing and the optional Advisor)
function lebDanger(f)
    if S.p[f.id] < 0 or not isrCanAttack(f) then return 0 end
    local p = chance(isrAtk(f), lebDef(f))
    local w = 1
    local pos = S.p[f.id]
    if pos <= 1 then w = 3 elseif pos <= 2 then w = 2 end
    if f.id == "COAST" then w = w + 0.5 end
    return p * w
end

function lebAIChoose()
    if S.lmor <= 5 and canDo("rally") then return "rally" end
    if S.fund < 2 and S.stab >= 5 and canDo("tax") then return "tax" end
    if canDo("plo") and besieged() and (S.siege >= 4 or S.lmor <= 3) then return "plo" end
    if S.fac.LF <= 1 and canDo("negotiate", "LF") and S.fund >= 3 then return "negotiate", "LF" end
    local bestF, bd = nil, 0
    for _, f in ipairs(FRONTS) do
        local d = lebDanger(f)
        if d > bd and S.lfort[f.id] < 2 then bestF, bd = f, d end
    end
    if bestF and bd >= 0.9 and canDo("fortify", bestF.id) then return "fortify", bestF.id end
    local atk, ap = nil, 0
    for _, f in ipairs(FRONTS) do
        if canDo("attack", f.id) then
            local p = chance(lebAtk(f), isrDef(f))
            if occupiedSoil(f) then p = p + 0.1 end
            if p > ap then atk, ap = f, p end
        end
    end
    if atk and ap >= 0.5 then return "attack", atk.id end
    if S.phase == 2 and canDo("raid") then return "raid" end
    if S.us < 7 and canDo("appeal") then return "appeal" end
    for _, id in ipairs({"PSP", "AMAL", "LNM", "LAF"}) do
        if S.fac[id] <= 1 and canDo("negotiate", id) then return "negotiate", id end
    end
    if S.syr < 3 and S.fund >= 4 and canDo("syria") then return "syria" end
    if S.air >= 4 and canDo("sam") then return "sam" end
    if bestF and bd >= 0.4 and canDo("fortify", bestF.id) then return "fortify", bestF.id end
    if S.iranOpen and S.irn < 1 and S.phase == 2 and canDo("iran") then return "iran" end
    if atk and ap >= 0.3 then return "attack", atk.id end
    return nil
end

function lebAITurn()
    local guard = 0
    while S.stage == "leb" and guard < 15 and not S.result do
        guard = guard + 1
        local a, arg = lebAIChoose()
        if not a then break end
        local ok = doAction(a, arg)
        if not ok then break end
    end
end

----------------------------------------------------------------- events
function ev(t) table.insert(EVENTS, t) end
EVENTS = {}

ev{id = "pfg", turn = 1, title = "Operation Peace for Galilee", date = "6 June 1982",
   text = "Three days after the attempted assassination of Israel's ambassador in London, Israel invades Lebanon along three axes. UNIFIL positions in the south are bypassed within hours.",
   fx = "Israel gets +1 action this turn. Lebanese Morale -1.",
   run = function() S.isrBonusAP = 1; add("lmor", -1) end}
ev{id = "mole", turn = 1, title = "Operation Mole Cricket 19", date = "9-10 June 1982",
   text = "Israeli aircraft destroy most of Syria's surface-to-air missile batteries in the Bekaa and shoot down dozens of Syrian jets without losing a plane in air combat.",
   fx = "Israeli Air Superiority +2. Syria -1.",
   run = function() add("air", 2); add("syr", -1) end}
ev{id = "syrcf", turn = 2, title = "Ceasefire with Syria", date = "11 June 1982",
   text = "Damascus and Jerusalem agree a ceasefire in the Bekaa. Lebanon can press Syria to accept it, or to keep fighting.",
   opts = {
       {label = "Urge Damascus to accept", fx = "The Bekaa front is frozen for 8 turns. Stability +1.", ai = 2,
        run = function() S.freeze = 8; add("stab", 1) end},
       {label = "Urge Damascus to fight on", fx = "Syria +1. US Pressure -1.", ai = 1,
        run = function() add("syr", 1); add("us", -1) end},
   }}
ev{id = "baabda", turn = 2, title = "The road to Baabda", date = "13 June 1982",
   text = "Israeli columns drive north towards the presidential palace at Baabda, where Lebanese Forces militiamen are waiting to meet them.",
   fx = "If the Coastal line is at Damour or closer to Beirut: Lebanese Forces -1, Lebanese Morale -1. Otherwise the advance stalls: Israeli Morale -1.",
   run = function()
       if S.p.COAST <= 2 then addFac("LF", -1); add("lmor", -1) else add("imor", -1) end
   end}
ev{id = "habib", turn = 3, title = "Philip Habib's mission", date = "June-August 1982",
   text = "US envoy Philip Habib shuttles between Beirut, Jerusalem and Arab capitals looking for a way to end the siege.",
   fx = "US Pressure +1. The PLO evacuation deal becomes available while Israel is at the gates of Beirut.",
   run = function() add("us", 1); S.habib = true end}
ev{id = "reagan", turn = 11, cond = function() return besieged() end, title = "Reagan calls Begin", date = "12 August 1982",
   text = "After a day of heavy bombardment of West Beirut, President Reagan telephones Prime Minister Begin and demands that it stop.",
   fx = "US Pressure +2. Israel cannot attack Beirut this turn.",
   run = function() add("us", 2); S.reagan = true end}
ev{id = "bashir", turn = 12, title = "Bashir Gemayel elected President", date = "23 August 1982",
   text = "Parliament elects the Lebanese Forces commander Bashir Gemayel as President, with many Muslim deputies staying away.",
   fx = "Stability +1. If the Lebanese Forces are loyal (2+): Lebanese Forces +1. Otherwise Israel sees an ally in Baabda: Israeli Morale +1.",
   run = function() S.bashir = true; add("stab", 1); if S.fac.LF >= 2 then addFac("LF", 1) else add("imor", 1) end end}
ev{id = "bashird", turn = 14, cond = function() return S.bashir end, title = "Bashir Gemayel assassinated", date = "14 September 1982",
   text = "A bomb destroys the Phalange headquarters in Achrafieh, killing the president-elect nine days before he was due to take office. Israeli forces move into West Beirut.",
   fx = "Stability -2, Lebanese Forces -1. If Israel is at the gates of Beirut and no peacekeepers protect it, Israel makes a free attack on Beirut at +1.",
   run = function()
       add("stab", -2); addFac("LF", -1)
       if S.p.COAST <= 1 and S.p.COAST >= 0 and S.mnfT == 0 and not S.mnf then
           resolveAttack("I", front("COAST"), 1)
       end
   end}
ev{id = "lnrf", turn = 14, title = "The Lebanese National Resistance Front", date = "16 September 1982",
   text = "Leftist and nationalist parties call for armed resistance against the occupation of Lebanese territory.",
   fx = "Resistance +1 (unlocks raids from the next phase).",
   run = function() add("res", 1) end}
ev{id = "amin", turn = 15, title = "Amin Gemayel elected President", date = "21 September 1982",
   text = "Bashir's elder brother Amin is elected with much wider support, promising to rebuild the state and its army.",
   fx = "Stability +1. Lebanese Army +1.",
   run = function() add("stab", 1); addFac("LAF", 1) end}
ev{id = "protest", turn = 16, title = "Mass protest in Tel Aviv", date = "25 September 1982",
   text = "Hundreds of thousands of Israelis rally in Tel Aviv demanding an inquiry into the war and its conduct.",
   fx = "Israeli Morale -1.",
   run = function() add("imor", -1) end}
ev{id = "mnf", turn = 17, title = "The Multinational Force returns", date = "29 September 1982",
   text = "American, French and Italian troops return to Beirut, later joined by a British contingent.",
   fx = "Beirut is protected from Israeli attack until the force leaves. US Pressure +1.",
   run = function() S.mnf = true; add("us", 1) end}
ev{id = "kahan", turn = 19, title = "The Kahan Commission reports", date = "February 1983",
   text = "Israel's commission of inquiry into the Sabra and Shatila massacre finds Defence Minister Ariel Sharon personally responsible for failing to prevent it. He leaves the defence ministry.",
   fx = "Israeli Morale -1. US Pressure +1.",
   run = function() add("imor", -1); add("us", 1) end}
ev{id = "may17", turn = 21, title = "The 17 May Agreement", date = "17 May 1983",
   text = "US-brokered talks produce an agreement ending the state of war and setting security arrangements in the south. Israel's withdrawal is tied to Syria's.",
   opts = {
       {label = "Sign it", fx = "US Pressure +2, Israeli Morale +1, Stability -2, Syria -1.", ai = 1,
        run = function() S.may17 = true; add("us", 2); add("imor", 1); add("stab", -2); add("syr", -1) end},
       {label = "Refuse to sign", fx = "Syria +1, Stability +1, US Pressure -1, Lebanese Forces -1.", ai = 2,
        run = function() add("syr", 1); add("stab", 1); add("us", -1); addFac("LF", -1) end},
   }}
ev{id = "nsf", turn = 22, title = "The National Salvation Front", date = "July 1983",
   text = "Walid Jumblatt, Rashid Karami and Suleiman Frangieh form an opposition front backed by Damascus.",
   fx = "Druze PSP +1, Amal +1, Syria +1, Lebanese Forces -1, Stability -1.",
   run = function() addFac("PSP", 1); addFac("AMAL", 1); add("syr", 1); addFac("LF", -1); add("stab", -1) end}
ev{id = "mountain", turn = 23, title = "The Mountain War", date = "September 1983",
   text = "The IDF pulls back from the Chouf to the Awali river, and the Druze PSP and the Lebanese Forces fight for the mountains it leaves.",
   fx = "If Israeli Morale is 7 or less, Israel withdraws to the Awali (Coast and Mountain lines move to space 3 if deeper). Druze PSP +1, Lebanese Forces -1, Stability -1.",
   run = function()
       if S.imor <= 7 then
           for _, id in ipairs({"COAST", "MOUNT"}) do
               while S.p[id] < 3 do moveLine(front(id), 1) end
           end
       end
       addFac("PSP", 1); addFac("LF", -1); add("stab", -1)
   end}
ev{id = "feb6", turn = 25, title = "Uprising in West Beirut", date = "6 February 1984",
   text = "Amal and PSP fighters take control of West Beirut. Muslim units of the army refuse to fight them, and the Multinational Force prepares to leave.",
   fx = "Lebanese Army -1, Amal +1, Druze PSP +1. The Multinational Force leaves. US Pressure -2.",
   run = function() addFac("LAF", -1); addFac("AMAL", 1); addFac("PSP", 1); S.mnf = false; add("us", -2) end}
ev{id = "abrog", turn = 26, title = "Lausanne and the end of the 17 May Agreement", date = "March 1984",
   text = "Under Syrian pressure the government cancels the 17 May Agreement, and the factions meet for reconciliation talks in Switzerland.",
   fx = "If the agreement was signed: Syria +1, Stability +1, US Pressure -1. Otherwise: Stability +1.",
   run = function() add("stab", 1); if S.may17 then add("syr", 1); add("us", -1) end end}
ev{id = "cabinet", turn = 31, title = "Israel's cabinet votes on withdrawal", date = "14 January 1985",
   text = "The new national unity government debates a phased withdrawal to a security zone along the border.",
   fx = "If Israeli Morale is 5 or less, Israel withdraws to the security zone (the gold rings) and gains 1 Morale. Otherwise the occupation continues and Israeli Morale -1.",
   run = function() if S.imor <= 5 then S.withdraw = true; add("imor", 1) else add("imor", -1) end end}
ev{id = "ironfist", turn = 32, cond = function() return deep() > 0 or occupiedSoil(front("COAST")) end, title = "The Iron Fist", date = "February-March 1985",
   text = "As it withdraws, the IDF launches sweeping raids on southern villages suspected of supporting the resistance.",
   fx = "Lebanese Morale -1. Raids are -1 for the rest of the game. US Pressure +1.",
   run = function() add("lmor", -1); S.raidMalus = 1; add("us", 1) end}

-- random pool (each at most once, drawn when no dated event is due)
ev{id = "bashirc", from = 3, to = 11, title = "Bashir Gemayel courts Israel", date = "Summer 1982",
   text = "The Lebanese Forces commander meets Israeli leaders while his rivals accuse him of collaboration.",
   opts = {
       {label = "Confront him", fx = "Lebanese Forces -1, Murabitun/LNM +1, Stability +1.", ai = 1,
        run = function() addFac("LF", -1); addFac("LNM", 1); add("stab", 1) end},
       {label = "Bring him into the coalition", fx = "Lebanese Forces +1, Murabitun/LNM -1, Druze PSP -1.", ai = 2,
        run = function() addFac("LF", 1); addFac("LNM", -1); addFac("PSP", -1) end},
   }}
ev{id = "bomb", from = 4, to = 13, cond = function() return besieged() end, title = "Bombardment of West Beirut", date = "July-August 1982",
   text = "Israeli artillery, ships and aircraft pound West Beirut. Foreign television crews broadcast the damage worldwide.",
   fx = "Lebanese Morale -1. US Pressure +2.", run = function() add("lmor", -1); add("us", 2) end}
ev{id = "water", from = 3, to = 13, cond = function() return besieged() end, title = "Water and power cut", date = "July 1982",
   text = "Water, electricity and fuel supplies to West Beirut are cut off during the siege.",
   fx = "Funds -2. US Pressure +1.", run = function() add("fund", -2); add("us", 1) end}
ev{id = "irgc", from = 4, to = 17, title = "Revolutionary Guards in Baalbek", date = "July 1982",
   text = "Iranian Revolutionary Guards arrive in the Bekaa through Syria and begin training Lebanese Shia volunteers.",
   fx = "Unlocks the Iranian support action.", run = function() S.iranOpen = true end}
ev{id = "gulf", from = 1, to = 33, title = "Gulf aid", date = "1982-1985",
   text = "Saudi Arabia and the Gulf states pledge money for relief and reconstruction.",
   fx = "Funds +3.", run = function() add("fund", 3) end}
ev{id = "soviet", from = 5, to = 33, title = "Soviet resupply of Syria", date = "Late 1982",
   text = "Moscow replaces Syria's lost aircraft and sends modern SA-5 air-defence systems with Soviet crews.",
   fx = "Syria +1. Israeli Air Superiority -1.", run = function() add("syr", 1); add("air", -1) end}
ev{id = "fez", from = 13, to = 18, title = "The Fez summit", date = "September 1982",
   text = "Arab leaders meeting in Fez adopt a common peace plan and call for Israel's withdrawal from Lebanon.",
   fx = "Lebanese Morale +1. US Pressure +1.", run = function() add("lmor", 1); add("us", 1) end}
ev{id = "chouf", from = 18, to = 33, title = "Clashes in the Chouf", date = "1983",
   text = "Druze and Lebanese Forces militias clash in the mountain villages.",
   fx = "Stability -1.", run = function() add("stab", -1) end}
ev{id = "reserv", from = 18, to = 33, title = "Reservists protest", date = "1983",
   text = "Israeli reservists returning from Lebanon campaign against the war, and a few refuse to serve there again.",
   fx = "Israeli Morale -1.", run = function() add("imor", -1) end}
ev{id = "costocc", from = 18, to = 33, cond = function() return deep() >= 2 end, title = "The cost of occupation", date = "1983-1984",
   text = "Casualties mount as the IDF holds long supply lines through hostile territory.",
   fx = "Israeli Morale -1.", run = function() add("imor", -1) end}
ev{id = "unifil", from = 1, to = 33, cond = function() return S.p.COAST >= 4 end, title = "UNIFIL stands its ground", date = "1982-1985",
   text = "UN peacekeepers keep their posts in the south and report on every movement.",
   fx = "Coastal Road fortification +1 (up to 2).", run = function() S.lfort.COAST = math.min(2, S.lfort.COAST + 1) end}
ev{id = "port", from = 1, to = 33, cond = function() return S.p.COAST >= 1 end, title = "The port of Beirut reopens", date = "1982-1985",
   text = "Ships return to the port of Beirut and customs revenue flows again.",
   fx = "Funds +2.", run = function() add("fund", 2) end}
ev{id = "amalt", from = 18, to = 33, title = "Amal turns against the occupation", date = "1983",
   text = "Shia villagers who at first welcomed the end of PLO rule in the south turn against the Israeli presence.",
   fx = "Amal +1. Resistance +1.", run = function() addFac("AMAL", 1); add("res", 1) end}
ev{id = "islres", from = 20, to = 33, cond = function() return S.irn >= 1 end, title = "The Islamic Resistance", date = "1983-1985",
   text = "New Iranian-backed Shia groups carry out attacks on Israeli forces in the south.",
   fx = "Resistance +1. Stability -1. US Pressure -1.", run = function() add("res", 1); add("stab", -1); add("us", -1) end}
ev{id = "infl", from = 19, to = 33, title = "Israel's economic crisis", date = "1983-1984",
   text = "Inflation in Israel heads towards several hundred percent a year, and the bank shares crash of October 1983 shakes confidence.",
   fx = "Israeli Morale -1.", run = function() add("imor", -1) end}
ev{id = "lira", from = 18, to = 33, title = "The lira slides", date = "1984",
   text = "The Lebanese pound begins to lose value as the state's revenues collapse.",
   fx = "Funds -2.", run = function() add("fund", -2) end}
ev{id = "usaid", from = 18, to = 26, cond = function() return S.mnf end, title = "US aid to the Lebanese Army", date = "1983",
   text = "American trainers and equipment help rebuild the Lebanese Army's brigades.",
   fx = "Lebanese Army +1. Funds +1.", run = function() addFac("LAF", 1); add("fund", 1) end}
ev{id = "saudi", from = 5, to = 20, title = "Saudi mediation", date = "1982-1983",
   text = "Saudi envoys broker local truces between the Lebanese factions.",
   fx = "Stability +1.", run = function() add("stab", 1) end}
ev{id = "idfraid", from = 18, to = 33, cond = function() return deep() > 0 end, title = "IDF sweeps in the south", date = "1983-1984",
   text = "Israeli units search villages and detain suspected fighters.",
   fx = "Lebanese Morale -1. Israeli Morale +1.", run = function() add("lmor", -1); add("imor", 1) end}

function eventById(id) for _, e in ipairs(EVENTS) do if e.id == id then return e end end end

function queueEvents()
    S.queue = {}
    for _, e in ipairs(EVENTS) do
        if e.turn == S.turn and not S.firedEv[e.id] and (not e.cond or e.cond()) then table.insert(S.queue, e.id) end
    end
    if #S.queue == 0 and math.random() < 0.65 then
        local pool = {}
        for _, e in ipairs(EVENTS) do
            if e.from and S.turn >= e.from and S.turn <= e.to and not S.firedEv[e.id] and (not e.cond or e.cond()) then table.insert(pool, e.id) end
        end
        if #pool > 0 then table.insert(S.queue, pool[math.random(1, #pool)]) end
    end
end

----------------------------------------------------------------- turn flow
function startGame(diff)
    S = freshState()
    S.diff = diff or "normal"
    S.imor = 10
    if S.diff == "easy" then S.fund = 8; S.imor = 9 elseif S.diff == "hard" then S.fund = 5 end
    S.built = true
    log("The war begins. Difficulty: " .. S.diff .. ".")
    beginTurn()
end

function beginTurn()
    S.phase = (S.turn >= PHASE2_TURN) and 2 or 1
    S.reagan = false
    S.used = {}
    queueEvents()
    nextEvent()
end

function nextEvent()
    if S.result then return finish() end
    if #S.queue > 0 then
        local id = table.remove(S.queue, 1)
        S.firedEv[id] = true
        local e = eventById(id)
        S.pending = id
        S.stage = "event"
        if e.opts then
            -- the player chooses
        else
            e.run()
            log("EVENT - " .. e.title .. ": " .. e.fx)
            checkInstant()
        end
        if HEADLESS then
            if e.opts then chooseOption(aiOption(e)) else S.pending = nil; nextEvent() end
            return
        end
        refreshUI()
        return
    end
    S.pending = nil
    israelTurn()
    if S.result then return finish() end
    S.stage = "report"
    S.ap = lebAP()
    if HEADLESS then
        S.stage = "leb"; lebAITurn(); endTurn(); return
    end
    refreshUI()
end

function aiOption(e)
    local best, bi = -1, 1
    for i, o in ipairs(e.opts) do
        local sc = o.ai + math.random() * 0.5
        if sc > best then best, bi = sc, i end
    end
    return bi
end

function chooseOption(i)
    local e = eventById(S.pending)
    if not e or not e.opts then return end
    local o = e.opts[i]
    o.run()
    log("EVENT - " .. e.title .. ": " .. o.label .. " (" .. o.fx .. ")")
    S.pending = nil
    checkInstant()
    nextEvent()
end

function endTurn()
    if S.result then return finish() end
    -- upkeep
    local inc = 2 + ((S.p.COAST >= 1) and 1 or 0) + S.irn + ((S.stab >= 6) and 1 or 0)
    add("fund", inc)
    if S.phase == 2 then
        local d = deep()
        local th = ({easy = 5, normal = 8, hard = 9})[S.diff] or 8
        local drain = ((d >= th) and 1 or 0) + ((d >= th + 4) and 1 or 0)
        if drain > 0 then add("imor", -drain); log("The occupation costs Israel " .. drain .. " Morale.") end
    end
    if not S.isrGained and S.lmor < 8 then add("lmor", 1); log("The lines held this turn (Lebanese Morale +1).") end
    if S.phase == 2 and deep() <= 4 and S.imor < 8 then add("imor", 1); log("With no troops beyond the security zone, Israeli Morale recovers (+1).") end
    if besieged() then
        S.siege = S.siege + 1
        if S.siege % 3 == 0 then add("lmor", -1); log("The siege of Beirut grinds on (Lebanese Morale -1).") end
    else
        S.siege = 0
    end
    local per = (S.phase == 2) and 5 or 4
    while S.icas >= per do S.icas = S.icas - per; add("imor", -1); log("Israeli casualties mount (Israeli Morale -1).") end
    if S.stab <= 2 then
        local id = FACTION_ORDER[math.random(1, #FACTION_ORDER)]
        if S.fac[id] > 0 then addFac(id, -1); log("Instability: " .. FACTION_INFO[id].name .. " loyalty -1.") end
    end
    for _, id in ipairs({"LAF", "PSP", "AMAL", "LNM"}) do
        if S.fac[id] == 0 then add("stab", -1); log(FACTION_INFO[id].name .. " has broken with the government (Stability -1).") break end
    end
    if S.stab == 0 then add("lmor", -1); log("The state is collapsing (Lebanese Morale -1).") end
    if S.us >= 10 then add("imor", -1); log("Washington threatens to suspend aid (Israeli Morale -1).") end
    if S.us > 0 then add("us", -1) end
    if S.mnfT > 0 then S.mnfT = S.mnfT - 1 end
    if S.freeze > 0 then S.freeze = S.freeze - 1 end
    for _, f in ipairs(FRONTS) do if S.ifort[f.id] > 0 and math.random() < 0.3 then S.ifort[f.id] = S.ifort[f.id] - 1 end end
    checkInstant()
    if S.result then return finish() end
    S.turn = S.turn + 1
    if S.turn > #TURNS then
        S.result = finalResult()
        return finish()
    end
    beginTurn()
end

function israeliEndsTaken()
    local n = 0
    for _, f in ipairs(FRONTS) do if S.p[f.id] >= nsp(f) then n = n + 1 end end
    return n
end
function heartlandsFallen()
    local n = 0
    for _, f in ipairs(FRONTS) do if S.p[f.id] < 0 then n = n + 1 end end
    return n
end

function checkInstant()
    if S.result then return end
    if israeliEndsTaken() >= 2 then S.result = "rump_isr"
    elseif heartlandsFallen() >= 3 then S.result = "rump_leb"
    elseif S.lmor <= 0 then S.result = (S.p.COAST < 0) and "rump_leb" or "collapse"
    elseif S.imor <= 0 then
        for _, f in ipairs(FRONTS) do
            while S.p[f.id] < f.border do moveLine(f, 1) end
        end
        S.imor = 3; S.withdraw = false
        for _, f in ipairs(FRONTS) do S.ifort[f.id] = 0 end
        log("ISRAEL'S GOVERNMENT FALLS. Its successor orders a full withdrawal to the international border (Israeli Morale reset to 3).")
        if israeliEndsTaken() >= 2 then S.result = "rump_isr" end
    end
end

function finalResult()
    if S.p.COAST < 0 and (heartlandsFallen() >= 2 or S.stab <= 2) then return "rump_leb" end
    for _, f in ipairs(FRONTS) do if S.p[f.id] < f.sz then return "occupied" end end
    return "stalemate"
end

function finish()
    S.stage = "over"
    local r = RESULT_TEXT[S.result]
    log("GAME OVER - " .. r[1] .. ": " .. r[2])
    if not HEADLESS then
        refreshUI()
        broadcastToAll(r[1] .. " - " .. r[2], {1, 0.85, 0.4})
        updateChronicle()
    end
end

----------------------------------------------------------------- TTS: save/load
function onSave()
    if S == nil then return "" end
    return JSON.encode(S)
end

function onLoad(saved)
    math.randomseed(os.time())
    local ok = false
    if saved and saved ~= "" then
        local okD, data = pcall(JSON.decode, saved)
        if okD and type(data) == "table" and data.version == VERSION then S = data; ok = true end
    end
    if not ok then S = freshState() end
    if HEADLESS then return end
    Wait.frames(function()
        if not boardIntact() then buildBoard() else placeMarkers(true) end
        setupNotebook()
        refreshUI()
    end, 20)
end

----------------------------------------------------------------- TTS: board
function obj(g) if g == nil or g == "" then return nil end return getObjectFromGUID(g) end

function boardIntact()
    if not S.guids or not S.guids.board then return false end
    if obj(S.guids.board) == nil then return false end
    for _, k in ipairs(markerKeys()) do if obj(S.guids[k]) == nil then return false end end
    return true
end

function markerKeys()
    local t = {"TURN"}
    for _, f in ipairs(FRONTS) do table.insert(t, "F_" .. f.id) end
    for _, tr in ipairs(TRACKS) do table.insert(t, tr[1]) end
    for _, tr in ipairs(PATRONS) do table.insert(t, tr[1]) end
    for _, id in ipairs(FACTION_ORDER) do table.insert(t, id) end
    return t
end

function uvToWorld(u, v, lift)
    return {(u - 0.5) * BOARD_W * S.flip, BOARD_Y + (lift or 0.3), (0.5 - v) * BOARD_H * S.flip}
end

function fitTo(o, sx, sz)
    local ok, b = pcall(function() return o.getBoundsNormalized() end)
    if not ok or not b or not b.size or b.size.x < 0.001 then return end
    local sc = o.getScale()
    o.setScale({sc.x * sx / b.size.x, sc.y, sc.z * sz / b.size.z})
end

function refit(o, sx, sz, pos)
    local fn = function(q) fitTo(q, sx, sz); q.setPosition(pos); q.setLock(true) end
    pcall(fn, o)
    Wait.time(function() if o ~= nil then pcall(fn, o) end end, 2)
    Wait.time(function() if o ~= nil then pcall(fn, o) end end, 6)
end

function spawnTile(url, pos, sx, sz, name, rotY)
    local data = {
        Name = "Custom_Tile",
        Transform = {posX = pos[1], posY = pos[2], posZ = pos[3], rotX = 0, rotY = rotY, rotZ = 0, scaleX = 1, scaleY = 1, scaleZ = 1},
        ColorDiffuse = {r = 1, g = 1, b = 1}, Locked = true, Grid = false, Snap = false, Tooltip = false,
        Nickname = name or "",
        CustomImage = {ImageURL = url, ImageSecondaryURL = url, ImageScalar = 1.0, WidthScale = 0.0,
                       CustomTile = {Type = 0, Thickness = 0.1, Stackable = false, Stretch = true}},
    }
    local o = spawnObjectData({data = data, callback_function = function(t) refit(t, sx, sz, pos) end})
    return o.getGUID()
end

function spawnToken(url, pos, size, name)
    local data = {
        Name = "Custom_Token",
        Transform = {posX = pos[1], posY = pos[2], posZ = pos[3], rotX = 0, rotY = (S.flip == 1) and 180 or 0, rotZ = 0, scaleX = 0.3, scaleY = 1, scaleZ = 0.3},
        ColorDiffuse = {r = 1, g = 1, b = 1}, Locked = true, Tooltip = true, Nickname = name or "",
        CustomImage = {ImageURL = url, ImageSecondaryURL = "", ImageScalar = 1.0, WidthScale = 0.0,
                       CustomToken = {Thickness = 0.15, MergeDistancePixels = 15.0, StandUp = false, Stackable = false}},
    }
    local o = spawnObjectData({data = data, callback_function = function(t) refit(t, size, size, pos) end})
    return o.getGUID()
end

function buildBoard()
    for _, g in pairs(S.guids or {}) do local o = obj(g); if o then pcall(function() o.destruct() end) end end
    S.guids = {}
    local rot = (S.flip == 1) and 180 or 0
    S.guids.felt = spawnTile(FELT_URL, {0, BOARD_Y - 0.15, 0}, 64, 46, "War room", 0)
    S.guids.board = spawnTile(ART_BASE .. "LB_board.jpg", {0, BOARD_Y, 0}, BOARD_W, BOARD_H, "Cedars Under Fire", rot)
    for _, k in ipairs(markerKeys()) do
        local url, size, name
        if string.sub(k, 1, 2) == "F_" then
            url = ART_BASE .. "LB_front_" .. string.sub(k, 3) .. ".png"; size = 1.35; name = front(string.sub(k, 3)).name
        else
            url = ART_BASE .. "LB_m_" .. k .. ".png"; size = 0.85; name = k
        end
        S.guids[k] = spawnToken(url, markerPos(k), size, name)
    end
    Wait.time(function() placeMarkers(true) end, 7)
end

function markerPos(k)
    if k == "TURN" then local c = COORDS.turns[math.min(S.turn, #COORDS.turns)]; return uvToWorld(c[1], c[2], 0.35) end
    if string.sub(k, 1, 2) == "F_" then
        local f = front(string.sub(k, 3))
        local list = COORDS.fronts[f.id]
        local p = S.p[f.id]
        local c
        if p < 0 then c = {list[1][1] - 0.012, list[1][2] - 0.025}
        elseif p >= #list then c = {list[#list][1] + 0.012, list[#list][2] + 0.025}
        else c = list[p + 1] end
        return uvToWorld(c[1], c[2], 0.4)
    end
    local val, list
    if COORDS.tracks[k] then list = COORDS.tracks[k]; val = S[string.lower(k)]
    elseif COORDS.patrons[k] then list = COORDS.patrons[k]; val = S[string.lower(k)]
    else list = COORDS.factions[k]; val = S.fac[k] end
    local c = list[clamp(val, 0, #list - 1) + 1]
    return uvToWorld(c[1], c[2], 0.35)
end

function placeMarkers(instant)
    if HEADLESS or not S.guids then return end
    for _, k in ipairs(markerKeys()) do
        local o = obj(S.guids[k])
        if o then
            local pos = markerPos(k)
            pcall(function()
                if instant then o.setPosition(pos) else o.setPositionSmooth(pos, false, true) end
                if string.sub(k, 1, 2) == "F_" then
                    local f = front(string.sub(k, 3))
                    o.setName(f.name .. ": " .. lineName(f))
                    o.setDescription(frontTip(f))
                end
            end)
        end
    end
end

function frontTip(f)
    local t = "Line at " .. lineName(f) .. ". Lebanese forts " .. S.lfort[f.id] .. ", Israeli forts " .. S.ifort[f.id] .. ".\n"
    t = t .. "Israeli attack " .. isrAtk(f) .. " vs Lebanese defence " .. lebDef(f) .. " (" .. pct(chance(isrAtk(f), lebDef(f))) .. ").\n"
    t = t .. "Lebanese attack " .. lebAtk(f) .. " vs Israeli defence " .. isrDef(f) .. " (" .. pct(chance(lebAtk(f), isrDef(f))) .. ")."
    return t
end

----------------------------------------------------------------- TTS: notebook
function setupNotebook()
    pcall(function()
        local tabs = Notes.getNotebookTabs()
        local haveRules, haveChron = false, false
        for _, t in ipairs(tabs) do
            if t.title == "Cedars - Rules" then haveRules = true end
            if t.title == "Cedars - Chronicle" then haveChron = true end
        end
        if not haveRules then Notes.addNotebookTab({title = "Cedars - Rules", body = RULES_TEXT, color = "Green"}) end
        if not haveChron then Notes.addNotebookTab({title = "Cedars - Chronicle", body = "", color = "Green"}) end
    end)
    updateChronicle()
end

function updateChronicle()
    if HEADLESS then return end
    pcall(function()
        for _, t in ipairs(Notes.getNotebookTabs()) do
            if t.title == "Cedars - Chronicle" then
                Notes.editNotebookTab({index = t.index, body = table.concat(S.chron, "\n")})
            end
        end
    end)
end

----------------------------------------------------------------- TTS: UI
function setText(id, v) pcall(function() UI.setValue(id, v) end) end
function setAttr(id, a, v) pcall(function() UI.setAttribute(id, a, v) end) end
function show(id, on) setAttr(id, "active", on and "true" or "false") end
function enable(id, on) setAttr(id, "interactable", on and "true" or "false") end

function refreshUI()
    if HEADLESS then return end
    local st = S.stage
    show("setupPanel", st == "setup")
    show("mainPanel", st ~= "setup" and not S.hideMain)
    show("topBar", st ~= "setup")
    show("logPanel", st ~= "setup" and not S.hideMain)
    show("evPanel", st == "event" or st == "report")
    show("overPanel", st == "over" and not S.hideOver)
    for _, d in ipairs({"easy", "normal", "hard"}) do
        setAttr("diff_" .. d, "colors", (S.diff == d) and "#1C6B37|#2A8A4A|#14502A|#333333" or "#2A3038|#3D4756|#1B1F24|#15171A")
    end
    if st == "setup" then return end

    setText("statusText", string.format("TURN %d/%d  %s  |  LEBANON  Morale %d  Stability %d  Funds %d  Actions %d  |  ISRAEL  Morale %d  Air %d  |  US pressure %d",
        math.min(S.turn, #TURNS), #TURNS, TURNS[math.min(S.turn, #TURNS)], S.lmor, S.stab, S.fund, (st == "leb") and S.ap or 0, S.imor, S.air, S.us))

    for _, f in ipairs(FRONTS) do
        local id = f.id
        local ia, ld, la, id_ = isrAtk(f), lebDef(f), lebAtk(f), isrDef(f)
        local tags = {}
        if f.id == "BEKAA" and S.freeze > 0 then table.insert(tags, "ceasefire " .. S.freeze) end
        if f.id == "COAST" and besieged() then table.insert(tags, beirutProtected() and "BEIRUT PROTECTED" or "BEIRUT BESIEGED") end
        setText("fr_" .. id, string.format("<b>%s</b>  line: <b>%s</b> (%d/%d)%s", f.name, lineName(f), S.p[id], nsp(f) - 1,
            #tags > 0 and ("  [" .. table.concat(tags, ", ") .. "]") or ""))
        setText("fi_" .. id, string.format("Defence %d vs Israeli attack %d (they win %s)  |  forts L%d / I%d",
            ld, ia, pct(chance(ia, ld)), S.lfort[id], S.ifort[id]))
        local ok = canDo("attack", id)
        setText("atk_" .. id, "Attack " .. pct(chance(la, id_)))
        enable("atk_" .. id, ok)
        enable("fort_" .. id, (canDo("fortify", id)))
        setAttr("atk_" .. id, "tooltip", "Your attack " .. la .. " + d6 against Israeli defence " .. id_ .. " + d6. Win to move the line one space towards Israel. 1 action.")
    end
    for _, id in ipairs(FACTION_ORDER) do
        local v = S.fac[id]
        setText("fa_" .. id, string.format("<b>%s</b>  %s  (%d/3)", FACTION_INFO[id].name, "[" .. string.rep("#", v) .. string.rep("-", 3 - v) .. "]", v))
        setAttr("fa_" .. id, "tooltip", FACTION_INFO[id].eff)
        enable("neg_" .. id, (canDo("negotiate", id)))
    end
    local sb = (S.syr == 0) and -1 or (S.syr - 1)
    setText("pa_SYR", "<b>Syria</b> " .. S.syr .. "/4: Bekaa " .. ((sb >= 0) and "+" or "") .. sb .. (S.syr >= 3 and ", Mountain +1" or ""))
    setText("pa_PLO", string.format("<b>PLO</b> %d/4: %s", S.plo, S.plo >= 2 and "+1 Coast and Mountain" or "no bonus"))
    setText("pa_US", string.format("<b>US pressure</b> %d/10: %s", S.us, (S.us >= 8 and "Israel -2 actions, Beirut protected") or (S.us >= 5 and "Israel -1 action") or "no effect yet"))
    setText("pa_IRN", string.format("<b>Iran</b> %d/2  <b>Resistance</b> %d/3%s", S.irn, S.res, S.iranOpen and "" or "  (Iran: locked)"))
    for _, k in ipairs({"syria", "sam", "appeal", "plo", "iran", "rally", "tax", "raid"}) do enable("btn_" .. k, (canDo(k))) end
    enable("endBtn", st == "leb")

    local lines = {}
    for i = math.max(1, #S.log - 13), #S.log do table.insert(lines, S.log[i]) end
    setText("logText", table.concat(lines, "\n"))

    if st == "event" then
        local e = eventById(S.pending)
        setText("evTitle", e.title)
        setText("evDate", e.date)
        setText("evText", e.text .. (e.opts and "" or ("\n\n<b>Effect:</b> " .. e.fx)))
        show("evOpt1", e.opts ~= nil); show("evOpt2", e.opts ~= nil); show("evOk", e.opts == nil)
        if e.opts then
            setText("evOpt1", e.opts[1].label); setAttr("evOpt1", "tooltip", e.opts[1].fx)
            setText("evOpt2", e.opts[2].label); setAttr("evOpt2", "tooltip", e.opts[2].fx)
            setText("evText", e.text .. "\n\n<b>" .. e.opts[1].label .. ":</b> " .. e.opts[1].fx .. "\n<b>" .. e.opts[2].label .. ":</b> " .. e.opts[2].fx)
        end
    elseif st == "report" then
        setText("evTitle", "Israel's turn")
        setText("evDate", TURNS[S.turn])
        setText("evText", table.concat(S.report, "\n"))
        show("evOpt1", false); show("evOpt2", false); show("evOk", true)
    end
    if st == "over" then
        local r = RESULT_TEXT[S.result]
        setText("overTitle", r[1])
        setText("overText", r[2] .. "\n\nThe full record of your war is in the Notebook, under Cedars - Chronicle.")
    end
    placeMarkers(false)
end

function uiClick(player, value, id)
    if id == "startBtn" then startGame(S.diff); refreshUI(); return end
    if string.sub(id, 1, 5) == "diff_" then S.diff = string.sub(id, 6); refreshUI(); return end
    if id == "flipBtn" or id == "flipBtn2" then S.flip = -S.flip; buildBoard(); return end
    if id == "rebuildBtn" then buildBoard(); return end
    if id == "btnHide" then S.hideMain = not S.hideMain; setText("btnHide", S.hideMain and "Show panel" or "Hide panel"); refreshUI(); return end
    if id == "overClose" then S.hideOver = true; refreshUI(); return end
    if id == "newBtn" then S = (function() local g, fl = S.guids, S.flip; local s = freshState(); s.guids = g; s.flip = fl; return s end)(); refreshUI(); placeMarkers(false); return end
    if id == "evOk" then
        if S.stage == "event" then S.pending = nil; nextEvent()
        elseif S.stage == "report" then S.stage = "leb" end
        refreshUI(); updateChronicle(); return
    end
    if id == "evOpt1" or id == "evOpt2" then chooseOption(id == "evOpt1" and 1 or 2); refreshUI(); return end
    if id == "endBtn" then
        if S.stage ~= "leb" then return end
        log("Lebanon ends its turn.", false)
        endTurn(); refreshUI(); updateChronicle(); return
    end
    local ok, msg
    local act, arg = string.match(id, "^(%a+)_(%a+)$")
    if act == "atk" then ok, msg = doAction("attack", arg)
    elseif act == "fort" then ok, msg = doAction("fortify", arg)
    elseif act == "neg" then ok, msg = doAction("negotiate", arg)
    elseif act == "btn" then ok, msg = doAction(arg)
    end
    if ok == false and msg then broadcastToColor(msg, player.color, {1, 0.6, 0.5}) end
    if S.result then finish() end
    refreshUI()
end
