--[[ Cedars Under Fire - a solitaire game of Lebanon, June 1982 - June 1985
     You defend Lebanon. An event deck drives the war: three Israeli armies advance down the
     roads to Beirut while you spend each card's actions to push them back and hold the factions together.
     The generated data block (roads, board coordinates, rules text) is inserted below by build_save.py.
]]

VERSION = 4
ART_BASE = "https://raw.githubusercontent.com/Janckuce/Tabletop/main/lebanon-1982/art/"
FELT_URL = "https://raw.githubusercontent.com/Janckuce/Tabletop/main/felt.jpg"
BOARD_W, BOARD_H = 44, 33
BOARD_Y = 1.0
HEADLESS = HEADLESS or false

FRONTS = {{id = "COAST", name = "Coastal Road", short = "Coast", start = 6, gold = 5, spaces = {{name = "BEIRUT", flags = "cap"}, {name = "Khalde", flags = ""}, {name = "Damour", flags = ""}, {name = "Sidon", flags = "city"}, {name = "Tyre", flags = "city"}, {name = "Naqoura", flags = "gold"}, {name = "Nahariya", flags = "start"}, {name = "Acre", flags = "city"}, {name = "HAIFA", flags = "cap"}}}, {id = "MOUNT", name = "Mountain Road", short = "Mountain", start = 6, gold = 5, spaces = {{name = "BEIRUT", flags = "cap"}, {name = "Aley", flags = "mtn"}, {name = "Beiteddine", flags = "mtn"}, {name = "Jezzine", flags = "mtn"}, {name = "Nabatieh", flags = ""}, {name = "Beaufort", flags = "mtn gold"}, {name = "Marjayoun", flags = "start"}, {name = "Metula", flags = ""}, {name = "SAFED", flags = "cap mtn"}}}, {id = "BEKAA", name = "Bekaa Road", short = "Bekaa", start = 6, gold = 5, spaces = {{name = "BEIRUT", flags = "cap"}, {name = "Sofar", flags = "mtn"}, {name = "Chtaura", flags = ""}, {name = "Joub Jannine", flags = ""}, {name = "Rashaya", flags = "mtn"}, {name = "Hasbaya", flags = "mtn gold"}, {name = "Majdal Shams", flags = "start mtn"}, {name = "Katzrin", flags = ""}, {name = "TIBERIAS", flags = "cap"}}}}
TRACKS = {{"LMOR", "Lebanese Morale", 0, 10}, {"FUND", "Funds", 0, 8}, {"DEP", "Syrian Dependency", 0, 10}, {"US", "US Pressure on Israel", 0, 6}, {"RESV", "Israeli Resolve", 0, 10}, {"RES", "Resistance", 0, 2}}
COORDS = {fronts = {COAST = {{0.26156, 0.29565}, {0.25663, 0.35509}, {0.2484, 0.39455}, {0.22208, 0.4682}, {0.16319, 0.6197}, {0.14443, 0.70072}, {0.12996, 0.75964}, {0.12502, 0.8012}, {0.09541, 0.86801}}, MOUNT = {{0.26156, 0.29565}, {0.29611, 0.33879}, {0.28953, 0.39718}, {0.29117, 0.47767}, {0.25794, 0.56394}, {0.27308, 0.59182}, {0.29348, 0.57341}, {0.28887, 0.61655}, {0.26189, 0.78121}}, BEKAA = {{0.26156, 0.29565}, {0.33065, 0.33773}, {0.37836, 0.33405}, {0.35533, 0.43137}, {0.37606, 0.49976}, {0.32407, 0.55342}, {0.35204, 0.62181}, {0.32572, 0.76805}, {0.27341, 0.87064}}}, tracks = {LMOR = {{0.71094, 0.04219}, {0.73633, 0.04219}, {0.76172, 0.04219}, {0.78711, 0.04219}, {0.8125, 0.04219}, {0.83789, 0.04219}, {0.86328, 0.04219}, {0.88867, 0.04219}, {0.91406, 0.04219}, {0.93945, 0.04219}, {0.96484, 0.04219}}, FUND = {{0.71094, 0.09141}, {0.73633, 0.09141}, {0.76172, 0.09141}, {0.78711, 0.09141}, {0.8125, 0.09141}, {0.83789, 0.09141}, {0.86328, 0.09141}, {0.88867, 0.09141}, {0.91406, 0.09141}}, DEP = {{0.71094, 0.14062}, {0.73633, 0.14062}, {0.76172, 0.14062}, {0.78711, 0.14062}, {0.8125, 0.14062}, {0.83789, 0.14062}, {0.86328, 0.14062}, {0.88867, 0.14062}, {0.91406, 0.14062}, {0.93945, 0.14062}, {0.96484, 0.14062}}, US = {{0.71094, 0.18984}, {0.73633, 0.18984}, {0.76172, 0.18984}, {0.78711, 0.18984}, {0.8125, 0.18984}, {0.83789, 0.18984}, {0.86328, 0.18984}}, RESV = {{0.71094, 0.23906}, {0.73633, 0.23906}, {0.76172, 0.23906}, {0.78711, 0.23906}, {0.8125, 0.23906}, {0.83789, 0.23906}, {0.86328, 0.23906}, {0.88867, 0.23906}, {0.91406, 0.23906}, {0.93945, 0.23906}, {0.96484, 0.23906}}, RES = {{0.71094, 0.28828}, {0.73633, 0.28828}, {0.76172, 0.28828}}}, factions = {LF = {{0.71094, 0.35378}, {0.73633, 0.35378}, {0.76172, 0.35378}, {0.78711, 0.35378}, {0.8125, 0.35378}, {0.83789, 0.35378}}, PSP = {{0.71094, 0.40299}, {0.73633, 0.40299}, {0.76172, 0.40299}, {0.78711, 0.40299}, {0.8125, 0.40299}, {0.83789, 0.40299}}, AMAL = {{0.71094, 0.45221}, {0.73633, 0.45221}, {0.76172, 0.45221}, {0.78711, 0.45221}, {0.8125, 0.45221}, {0.83789, 0.45221}}, LNM = {{0.71094, 0.50143}, {0.73633, 0.50143}, {0.76172, 0.50143}, {0.78711, 0.50143}, {0.8125, 0.50143}, {0.83789, 0.50143}}, LAF = {{0.71094, 0.55065}, {0.73633, 0.55065}, {0.76172, 0.55065}, {0.78711, 0.55065}, {0.8125, 0.55065}, {0.83789, 0.55065}}}, eras = {{0.74731, 0.63646}, {0.84546, 0.63646}, {0.9436, 0.63646}}}
RULES_TEXT = [==[CEDARS UNDER FIRE - a solitaire game of Lebanon, June 1982 - June 1985
You defend Lebanon alone. An event deck drives the war.

1. HOW TO WIN
- TOTAL VICTORY (Israel reduced to a rump state): at any moment you hold two of Haifa, Safed and Tiberias.
- MINOR VICTORY (stalemate): the last card, The security zone (June 1985), is drawn and every Israeli army is at its gold ring or further back.
- DEFEAT (occupation): the last card is drawn and any Israeli army is deeper than its gold ring. Also at once if Syrian Dependency reaches 10 (Lebanon becomes a Syrian protectorate).
- TOTAL DEFEAT (Lebanon reduced to a rump state): at once if an Israeli army enters Beirut, if Morale reaches 0, or if three factions are in revolt.
Difficulty: Easy gives Israeli armies -1 strength, Israeli Resolve 8, US Pressure 2, Morale 8 and 5 Funds. Normal: Israeli Resolve 10, Morale 7, 4 Funds. Hard: Israeli armies +1 strength, Israeli Resolve 10, Morale 6, 3 Funds.

2. THE ROADS
Three roads lead to Beirut: the Coastal Road (from Haifa), the Mountain Road (from Safed) and the Bekaa Road (from Tiberias). Spaces are numbered from Beirut (0) to the Israeli city (8). Each road holds one Israeli army marker, starting on space 6 (red dashed ring).
- An Israeli ADVANCE moves an army one space towards Beirut. Advancing into a Mountain space stalls on a die roll of 1. If the army takes Sidon or Tyre, Morale -1.
- If an army would enter Beirut, Lebanon falls - unless Beirut is protected (US Pressure 4+, or peacekeepers are in the city), or the PLO is still in the city and you roll 3 or more on a die. Then the city is shelled instead: US Pressure +1, and Morale -1 (only once per card).
- A Syrian brigade on the road cancels one advance there, and is spent.
- Your OFFENSIVE pushes an army back one space. Pushing it past its Israeli city takes the city (Israeli Resolve -2), but you may only attack a city while Israeli Resolve is 3 or less.
- The gold ring (space 5: Naqoura, Beaufort, Hasbaya) is the border strip Israel held from 1985.

3. A TURN
a) Press DRAW CARD. The top card of the event deck (left of the map) is turned face up in the play spot below it, and its effects happen at once. The card in play before it goes to the played-cards pile. Some cards ask you to choose: press A or B in the side panel.
b) Israeli initiative: roll a die. The table depends on the era:
   Era I (Invasion): 1-3 Coast, 4-5 Mountain, 6 Bekaa.
   Era II (Occupation): 1-2 Coast, 3-4 Mountain, 5 Bekaa, 6 Coast.
   Era III (Withdrawal): 1-2 Coast, 3 Mountain, 4 Bekaa, 5-6 no attack.
   While Israeli Resolve is 3 or less, a 5 or 6 means no attack. After the cabinet votes to withdraw, Israel stops attacking.
   The chosen army advances one space. In Era I, roll a second die: on 4-6 Israel rolls initiative a second time.
c) Spend the actions printed on the card (+1 while the Lebanese Army's unrest is 1 or less; -1 if it is in revolt; never fewer than 1).
d) Press END TURN for upkeep.

4. ACTIONS
- Offensive (1 action, at most one per road per card): roll a die and add your modifiers; you succeed if the total beats the army's strength. A roll of 1 always fails and costs 1 Morale. Every 3 successes cost Israel 1 Resolve.
- Syrian brigade (1 action): put a brigade on a road (one per road). +1 to offensives there; it cancels the next advance on that road, then it is spent. Syrian Dependency +1.
- Concede (1 action, 1 Fund): a faction's unrest -1. A concession to the Lebanese Forces angers one of the Druze PSP, Amal or Murabitun on a die roll of 1-2; a concession to anyone else angers the Lebanese Forces on a 1.
- Repress (1 action): a faction's unrest -2, Morale -1, and Lebanese Army unrest +1 (unless you repress the army).
- Appeal to Washington (1 action, 1 Fund, once per card): US Pressure +1.
- Gulf loans (1 action, once per card): Funds +2.
- Rally (1 action, 1 Fund, once per card): Morale +1.
- PLO evacuation (1 action; after the Habib card, with the Coastal army at Damour or Khalde): the PLO leaves (its +1 is lost), peacekeepers protect Beirut for 4 cards, US Pressure +2, Murabitun/LNM unrest +1.

5. ISRAELI STRENGTH AND YOUR MODIFIERS
Israeli army strength: 4; +1 on its start space or further back; +1 more on the Israeli city; Bekaa +1 in Era I after Mole Cricket 19; Coast and Mountain +1 if the Lebanese Forces revolt; difficulty -1/0/+1.
Your modifiers:
- PLO (until it leaves): +1 Coast and Mountain.
- Syrian brigade on that road: +1.
- Bekaa: +1 if Syrian Dependency is 3 or more (the Syrian army), +1 if Syria fought on in June 1982, +1 after Soviet resupply.
- Druze PSP calm (unrest 2 or less): +1 Mountain. In revolt: -1 Mountain.
- Amal calm, from Era II: +1 Coast and Mountain. In revolt: -1 Coast.
- Murabitun/LNM calm: +1 Coast when the army is at Damour or Khalde.
- Resistance (0-2), from Era II, against armies at the gold ring or deeper: +1 per level (-1 after the Iron Fist).
- Morale 3 or less: -1.

6. FACTIONS
Five factions have unrest from 0 to 5: Lebanese Forces, Druze PSP, Amal, Murabitun/LNM and the Lebanese Army. At 5 a faction revolts in upkeep and stays in revolt: Morale -1 (-2 for the Murabitun/LNM), and it loses its bonus or gives a penalty (see section 5; a revolting army costs you an action every card). Three revolts end the game.
The Lebanese Forces' unrest also rises by 1 whenever Syrian Dependency rises to 6 or more, and in every upkeep while it is 7 or more.

7. UPKEEP
- Pay the army: Funds -1. If you have no Funds, Morale -1 instead.
- From Era II, if the Israeli armies are 9 or more spaces deeper than their gold rings in total, Israeli Resolve -1.
- Lebanese Forces unrest +1 if Syrian Dependency is 7+.
- Factions at unrest 5 revolt.
- Peacekeeper and ceasefire timers count down.
- If Israeli Resolve is 0, Israel's will breaks: every army falls back up to 2 spaces, but no further than its gold ring, and Resolve resets to 5.

8. THE DECK
The deck lies face down to the left of the map, with the card in play below it and the played cards below that. Hover over a card, or press Alt, to read it. If cards get moved or lost, press Reset cards in the top bar.
42 cards in three eras. Each era opens with fixed cards (Operation Peace for Galilee and Mole Cricket 19; Amin Gemayel and the Multinational Force; the West Beirut uprising), the rest are shuffled, and the last card is always The security zone.

9. TIPS
- The first weeks decide Beirut. Get US Pressure to 4 or put Syrian brigades on the Coastal Road before the army reaches Khalde.
- Every Syrian brigade buys time but draws Lebanon closer to Damascus and angers the Lebanese Forces.
- From Era II the war turns: the Resistance and the cost of occupation wear down Israeli Resolve. Use it to clear the roads back to the gold rings before June 1985.
- Total victory is meant to be very hard.

Historical note: the events and places are real; the numbers are a game abstraction. The game takes no side on the politics of the war; it models the pressures Lebanon's government faced.
]==]

FACTION_ORDER = {"LF", "PSP", "AMAL", "LNM", "LAF"}
FACTION_INFO = {
    LF = {name = "Lebanese Forces", eff = "Concessions to them anger the others. Rises when Syrian Dependency is 7+. REVOLT: they fight beside the IDF (Israeli armies +1 on Coast and Mountain)."},
    PSP = {name = "Druze PSP", eff = "At unrest 2 or less: +1 to Mountain offensives. REVOLT: -1 to Mountain offensives."},
    AMAL = {name = "Amal", eff = "From Era II, at unrest 2 or less: +1 to Coast and Mountain offensives. REVOLT: -1 to Coast offensives."},
    LNM = {name = "Murabitun / LNM", eff = "At unrest 2 or less: +1 to Coastal offensives at Khalde and Damour. REVOLT: Morale -1 more."},
    LAF = {name = "Lebanese Army", eff = "At unrest 1 or less: +1 action every card. Rises when you repress another faction. REVOLT: -1 action every card."},
}
RESULT_TEXT = {
    rump_leb = {"TOTAL DEFEAT", "An Israeli army has entered Beirut. Lebanon is reduced to a rump state under a government Israel chooses."},
    collapse = {"TOTAL DEFEAT", "The Lebanese state has collapsed. With its factions in revolt and its people exhausted, Lebanon is reduced to a rump state."},
    protect = {"DEFEAT", "Damascus now runs Lebanon's army and foreign policy. Lebanon survives as a Syrian protectorate, occupied in all but name."},
    occupied = {"DEFEAT", "Lebanon survives, but in June 1985 Israeli troops still hold Lebanese towns beyond the border strip. The country remains occupied."},
    stalemate = {"MINOR VICTORY", "Stalemate. Israel holds no more than the border strip, and Lebanon's government and capital still stand."},
    rump_isr = {"TOTAL VICTORY", "The war has turned completely. Lebanese and allied forces hold two of northern Israel's cities, and Israel is left as a rump state."},
}
INITIATIVE = {
    {"COAST", "COAST", "COAST", "MOUNT", "MOUNT", "BEKAA"},
    {"COAST", "COAST", "MOUNT", "MOUNT", "BEKAA", "COAST"},
    {"COAST", "COAST", "MOUNT", "BEKAA", false, false},
}

----------------------------------------------------------------- state
function freshState()
    local s = {
        version = VERSION, stage = "setup", diff = "normal", era = 1, deck = {}, drawn = 0, card = nil,
        lmor = 7, fund = 4, dep = 1, us = 1, resv = 10, res = 0,
        unrest = {LF = 2, PSP = 1, AMAL = 2, LNM = 1, LAF = 1}, revolted = {},
        p = {}, brig = {},
        plo = true, habib = false, mnfT = 0, mnf = false, freeze = 0, withdrawn = false,
        flags = {}, succ = 0, ap = 0, used = {}, cardLog = {}, init = "",
        log = {}, chron = {}, result = nil, guids = {}, flip = 1,
    }
    for _, f in ipairs(FRONTS) do s.p[f.id] = f.start; s.brig[f.id] = false end
    return s
end

function clamp(v, a, b) if v < a then return a elseif v > b then return b end return v end
function front(id) for _, f in ipairs(FRONTS) do if f.id == id then return f end end end
function has(flags, w) return string.find(" " .. flags .. " ", " " .. w .. " ", 1, true) ~= nil end
function d6() return math.random(1, 6) end
function sp(f, p) return f.spaces[p + 1] end
LIMITS = {lmor = 10, fund = 8, dep = 10, us = 6, resv = 10, res = 2}

function log(msg, chron)
    table.insert(S.log, msg)
    while #S.log > 60 do table.remove(S.log, 1) end
    if S.cardLog then table.insert(S.cardLog, msg) end
    if chron ~= false then
        local c = S.card and CARDS[S.card]
        table.insert(S.chron, (c and c.date or "") .. ": " .. msg)
    end
end

function add(key, v)
    local old = S[key]
    S[key] = clamp(S[key] + v, 0, LIMITS[key])
    if key == "dep" and S[key] >= 6 and S[key] > old then unrest("LF", 1, true) end
end

function unrest(id, v, quiet)
    if S.revolted[id] then return end
    S.unrest[id] = clamp(S.unrest[id] + v, 0, 5)
    if not quiet and v ~= 0 then log(FACTION_INFO[id].name .. " unrest " .. (v > 0 and "+" or "") .. v .. " (now " .. S.unrest[id] .. ").", false) end
end
function calm(id) return not S.revolted[id] and S.unrest[id] <= 2 end
function revolts() local n = 0 for _, id in ipairs(FACTION_ORDER) do if S.revolted[id] then n = n + 1 end end return n end
function diffMod() return ({easy = -1, normal = 0, hard = 1})[S.diff] or 0 end

function posName(f)
    local p = S.p[f.id]
    if p >= #f.spaces then return sp(f, #f.spaces - 1).name .. " TAKEN" end
    return sp(f, p).name
end
function beirutProtected() return S.mnfT > 0 or S.mnf or S.us >= 4 end
function depth()
    local d = 0
    for _, f in ipairs(FRONTS) do d = d + math.max(0, f.gold - S.p[f.id]) end
    return d
end
function citiesTaken() local n = 0 for _, f in ipairs(FRONTS) do if S.p[f.id] >= #f.spaces then n = n + 1 end end return n end

----------------------------------------------------------------- Israeli advances
function advance(fid, n, why)
    local f = front(fid)
    for _ = 1, (n or 1) do
        if S.result then return end
        local p = S.p[fid]
        if fid == "BEKAA" and S.freeze > 0 then log("The Bekaa ceasefire holds: no advance."); return end
        if S.brig[fid] then
            S.brig[fid] = false
            log("A Syrian brigade blunts the Israeli advance on the " .. f.name .. " (brigade spent).")
            return
        end
        local np = p - 1
        if np == 0 then
            local held = (not beirutProtected()) and S.plo and d6() >= 3
            if held then log("Israeli troops probe West Beirut, but the PLO and its allies hold the city.") end
            if beirutProtected() or held then
                add("us", 1)
                if not S.used.shelled then S.used.shelled = true; add("lmor", -1); log("Beirut is shelled but not stormed. Morale -1, US Pressure +1.")
                else log("Beirut is shelled again but not stormed. US Pressure +1.") end
                return
            end
            S.p[fid] = 0
            log("THE " .. string.upper(f.short) .. " ARMY ENTERS BEIRUT.")
            S.result = "rump_leb"
            return
        end
        local target = sp(f, np)
        if has(target.flags, "mtn") and d6() == 1 then
            log("The advance on " .. target.name .. " stalls in the mountains.")
            return
        end
        S.p[fid] = np
        if p >= #f.spaces then log("Israel retakes " .. sp(f, #f.spaces - 1).name .. ".") end
        log("Israeli army on the " .. f.name .. " advances to " .. target.name .. (why and (" (" .. why .. ")") or "") .. ".")
        if has(target.flags, "city") and np < f.gold then add("lmor", -1); log(target.name .. " falls (Morale -1).") end
    end
end

function pushBack(fid, n, why)
    local f = front(fid)
    for _ = 1, (n or 1) do
        if S.p[fid] >= #f.spaces then return end
        S.p[fid] = S.p[fid] + 1
        if S.p[fid] >= #f.spaces then
            add("resv", -2)
            log(sp(f, #f.spaces - 1).name .. " IS TAKEN by Lebanese and allied forces. Israeli Resolve -2.")
        else
            log("Israeli army on the " .. f.name .. " falls back to " .. posName(f) .. (why and (" (" .. why .. ")") or "") .. ".")
        end
    end
end

function rollInitiative()
    if S.withdrawn and S.era == 3 then S.init = "Israel is withdrawing: no initiative."; log(S.init); return end
    local r = d6()
    local fid = INITIATIVE[S.era][r]
    if S.resv <= 3 and r >= 5 then fid = false end
    if not fid then
        S.init = "Israeli initiative: rolled " .. r .. ", no attack."
        log(S.init)
        return
    end
    S.init = "Israeli initiative: rolled " .. r .. ", the " .. front(fid).name .. " army attacks."
    log(S.init)
    advance(fid, 1)
end

function initiativePhase()
    rollInitiative()
    if S.era == 1 and not S.result and d6() >= 4 then
        local first = S.init
        rollInitiative()
        S.init = first .. " Second roll: " .. string.gsub(S.init, "Israeli initiative: ", "")
    end
end

----------------------------------------------------------------- offensives
function israeliStrength(f)
    local p = S.p[f.id]
    local s = ((S.era == 2) and 5 or 4) + diffMod()
    if p >= f.start then s = s + 1 end
    if p >= f.start + 1 then s = s + 1 end
    if p == #f.spaces - 1 then s = s + 1 end
    if f.id == "BEKAA" and S.flags.air and S.era == 1 then s = s + 1 end
    if S.revolted.LF and (f.id == "COAST" or f.id == "MOUNT") then s = s + 1 end
    return s
end

function lebMods(f)
    local p = S.p[f.id]
    local m, why = 0, {}
    local function b(v, w) m = m + v; table.insert(why, (v > 0 and "+" or "") .. v .. " " .. w) end
    if S.plo and (f.id == "COAST" or f.id == "MOUNT") then b(1, "PLO") end
    if S.brig[f.id] then b(1, "Syrian brigade") end
    if f.id == "BEKAA" then
        if S.dep >= 3 then b(1, "Syrian army") end
        if S.flags.fightOn then b(1, "Syria fights on") end
        if S.flags.soviet then b(1, "Soviet arms") end
    end
    if f.id == "MOUNT" then
        if calm("PSP") then b(1, "Druze PSP") elseif S.revolted.PSP then b(-1, "PSP revolt") end
    end
    if (f.id == "COAST" or f.id == "MOUNT") and S.era >= 2 and calm("AMAL") then b(1, "Amal") end
    if f.id == "COAST" and S.revolted.AMAL then b(-1, "Amal revolt") end
    if f.id == "COAST" and p <= 2 and calm("LNM") then b(1, "Murabitun") end
    if S.era >= 2 and S.res > 0 and p <= f.gold then
        local r = S.res - (S.flags.ironfist and 1 or 0)
        if r > 0 then b(r, "Resistance") end
    end
    if S.lmor <= 3 then b(-1, "low Morale") end
    return m, table.concat(why, ", ")
end

function chanceOf(mods, str)
    local w = 0
    for r = 2, 6 do if r + mods > str then w = w + 1 end end   -- a natural 1 always fails
    return w / 6
end
function pct(x) return math.floor(x * 100 + 0.5) .. "%" end
function offChance(f) return chanceOf((lebMods(f)), israeliStrength(f)) end

----------------------------------------------------------------- actions
ACTIONS = {}
function canDo(name, arg)
    if S.stage ~= "act" then return false, "Draw a card first." end
    local a = ACTIONS[name]
    if a.ap > S.ap then return false, "No actions left on this card." end
    if (a.cost or 0) > S.fund then return false, "Not enough Funds." end
    if a.once and S.used[name] then return false, "Only once per card." end
    if a.check then return a.check(arg) end
    return true
end
function doAction(name, arg)
    local ok, why = canDo(name, arg)
    if not ok then return false, why end
    local a = ACTIONS[name]
    S.ap = S.ap - a.ap
    S.fund = S.fund - (a.cost or 0)
    if a.once then S.used[name] = true end
    local m = a.run(arg)
    checkEnd()
    return true, m
end

ACTIONS.offensive = {ap = 1,
    check = function(fid)
        local f = front(fid)
        if S.p[fid] >= #f.spaces then return false, "That city is already taken." end
        if fid == "BEKAA" and S.freeze > 0 then return false, "The Bekaa ceasefire holds." end
        if S.used["off" .. fid] then return false, "Only one offensive per road per card." end
        if S.p[fid] == #f.spaces - 1 and S.resv > 2 then return false, "Israel's will is not broken: taking a city needs Israeli Resolve 2 or less." end
        return true
    end,
    run = function(fid)
        local f = front(fid)
        local mods = lebMods(f)
        local str = israeliStrength(f)
        local r = d6()
        local win = r > 1 and r + mods > str
        S.used["off" .. fid] = true
        log("Offensive on the " .. f.name .. ": rolled " .. r .. (mods >= 0 and "+" or "") .. mods .. " against " .. str .. ", " .. (win and "success." or "failed."))
        if win then
            pushBack(fid, 1)
            S.succ = S.succ + 1
            local per = 3
            if S.succ >= per then S.succ = 0; add("resv", -1); log("Israeli casualties mount: Resolve -1.") end
        elseif r == 1 then
            add("lmor", -1); log("A costly failure: Morale -1.")
        end
        return win and "Success." or "Failed."
    end}
ACTIONS.brigade = {ap = 1,
    check = function(fid)
        if S.brig[fid] then return false, "A Syrian brigade is already on that road." end
        if S.p[fid] >= #front(fid).spaces then return false, "No Israeli army left on that road." end
        return true
    end,
    run = function(fid) S.brig[fid] = true; add("dep", 1); log("A Syrian brigade moves onto the " .. front(fid).name .. ". Syrian Dependency +1."); return "" end}
ACTIONS.concede = {ap = 1, cost = 1,
    check = function(id) if S.revolted[id] then return false, "That faction is in revolt." end if S.unrest[id] == 0 then return false, "Already at 0." end return true end,
    run = function(id)
        unrest(id, -1)
        if id == "LF" then
            if d6() <= 2 then local o = ({"PSP", "AMAL", "LNM"})[math.random(1, 3)]; log("The other communities resent it.", false); unrest(o, 1) end
        elseif d6() == 1 then log("The Lebanese Forces resent it.", false); unrest("LF", 1) end
        return ""
    end}
ACTIONS.repress = {ap = 1,
    check = function(id) if S.revolted[id] then return false, "That faction is in revolt." end if S.unrest[id] == 0 then return false, "Already at 0." end return true end,
    run = function(id)
        unrest(id, -2); add("lmor", -1); log("Repression of " .. FACTION_INFO[id].name .. ": Morale -1.")
        if id ~= "LAF" then unrest("LAF", 1) end
        return ""
    end}
ACTIONS.appeal = {ap = 1, cost = 1, once = true, check = function() if S.us >= 6 then return false, "US Pressure is at its maximum." end return true end,
    run = function() add("us", 1); log("Appeal to Washington: US Pressure +1."); return "" end}
ACTIONS.loans = {ap = 1, once = true, check = function() if S.fund >= 8 then return false, "Funds are full." end return true end,
    run = function() add("fund", 2); log("Gulf loans: Funds +2.", false); return "" end}
ACTIONS.rally = {ap = 1, cost = 1, once = true, check = function() if S.lmor >= 10 then return false, "Morale is at its maximum." end return true end,
    run = function() add("lmor", 1); log("Lebanon rallies: Morale +1.", false); return "" end}
ACTIONS.evac = {ap = 1,
    check = function()
        if not S.plo then return false, "The PLO has already left." end
        if not S.habib then return false, "Needs Philip Habib's mission (a card)." end
        if S.p.COAST > 2 then return false, "Only while the Coastal army is at Damour or Khalde." end
        return true
    end,
    run = function()
        S.plo = false; S.mnfT = 4; add("us", 2); unrest("LNM", 1)
        log("The PLO agrees to leave Beirut. Peacekeepers protect the city for 4 cards. US Pressure +2. The PLO bonus is lost.")
        return ""
    end}

function cardAP(c)
    if c.ap == 0 then return 0 end
    local ap = c.ap
    if calm("LAF") and S.unrest.LAF <= 1 then ap = ap + 1 end
    if S.revolted.LAF then ap = ap - 1 end
    return math.max(1, ap)
end

----------------------------------------------------------------- cards
CARDS, ORDER = {}, {}
function card(t) CARDS[t.id] = t; table.insert(ORDER, t.id) end

-- ERA I: Invasion
card{id = "pfg", era = 1, fixed = 1, ap = 2, title = "Operation Peace for Galilee", date = "6 June 1982",
     text = "Three days after the attempted assassination of Israel's ambassador in London, the IDF crosses into Lebanon along three axes. UNIFIL posts are bypassed within hours.",
     fx = "Every Israeli army advances 1. Morale -1.",
     run = function() advance("COAST", 1); advance("MOUNT", 1); advance("BEKAA", 1); add("lmor", -1) end}
card{id = "mole", era = 1, fixed = 2, ap = 1, title = "Operation Mole Cricket 19", date = "9-10 June 1982",
     text = "Israeli aircraft destroy most of Syria's missile batteries in the Bekaa and shoot down dozens of Syrian jets without losing one in air combat.",
     fx = "The Bekaa army is +1 strength for the rest of Era I. It advances 1.",
     run = function() S.flags.air = true; advance("BEKAA", 1) end}
card{id = "syrcf", era = 1, ap = 2, title = "Ceasefire with Syria", date = "11 June 1982",
     text = "Damascus and Jerusalem agree a ceasefire in the Bekaa. Lebanon can urge Syria to accept it, or to keep fighting.",
     opts = {
        {label = "Urge Damascus to accept", fx = "No advances or offensives on the Bekaa Road for the next 5 cards. Syrian Dependency -1.", ai = 2,
         run = function() S.freeze = 5; add("dep", -1) end},
        {label = "Urge Damascus to fight on", fx = "Bekaa offensives +1 for the rest of the game. Syrian Dependency +1.", ai = 1,
         run = function() S.flags.fightOn = true; add("dep", 1) end}}}
card{id = "yacoub", era = 1, ap = 2, title = "Battle of Sultan Yacoub", date = "10-11 June 1982",
     text = "Syrian armour ambushes an Israeli column in the western Bekaa.",
     fx = "Roll a die. 3 or more: the Bekaa army falls back 1. Otherwise it advances 1.",
     run = function() if d6() >= 3 then pushBack("BEKAA", 1, "ambushed at Sultan Yacoub") else advance("BEKAA", 1) end end}
card{id = "beaufort", era = 1, ap = 2, title = "The fall of Beaufort", date = "6-7 June 1982",
     text = "Israeli commandos storm the Crusader castle the PLO had held for a decade.",
     fx = "The Mountain army advances 1. Morale -1.",
     run = function() advance("MOUNT", 1); add("lmor", -1) end}
card{id = "baabda", era = 1, ap = 1, title = "The road to Baabda", date = "13 June 1982",
     text = "Israeli columns reach the presidential palace district, where Lebanese Forces militiamen greet them.",
     fx = "The Coastal army advances 1. Lebanese Forces unrest +1.",
     run = function() advance("COAST", 1); unrest("LF", 1) end}
card{id = "siege", era = 1, ap = 2, title = "Beirut encircled", date = "Late June 1982",
     text = "The IDF closes the ring around West Beirut, where the PLO leadership and half a million civilians are trapped.",
     fx = "The Coastal army advances 1. US Pressure +1.",
     run = function() advance("COAST", 1); add("us", 1) end}
card{id = "habib", era = 1, ap = 2, title = "Philip Habib's mission", date = "June-August 1982",
     text = "The US envoy shuttles between Beirut, Jerusalem and Arab capitals looking for a way out of the siege.",
     fx = "US Pressure +1. The PLO evacuation deal is now possible.",
     run = function() add("us", 1); S.habib = true end}
card{id = "bomb", era = 1, ap = 1, title = "Bombardment of West Beirut", date = "July-August 1982",
     text = "Israeli artillery, ships and aircraft pound West Beirut, and foreign television shows the damage worldwide.",
     fx = "If the Coastal army is at Damour or closer: Morale -1, US Pressure +2. Otherwise it advances 1.",
     run = function() if S.p.COAST <= 2 then add("lmor", -1); add("us", 2) else advance("COAST", 1) end end}
card{id = "reagan", era = 1, ap = 3, title = "Reagan calls Begin", date = "12 August 1982",
     text = "After the heaviest day of bombing of the siege, President Reagan telephones Prime Minister Begin and demands that it stop.",
     fx = "US Pressure +2.", run = function() add("us", 2) end}
card{id = "water", era = 1, ap = 1, title = "Water and power cut", date = "July 1982",
     text = "Water, electricity and fuel to West Beirut are cut off.",
     fx = "Funds -1. If the Coastal army is at Damour or closer: Morale -1 and US Pressure +1.",
     run = function() add("fund", -1); if S.p.COAST <= 2 then add("lmor", -1); add("us", 1) end end}
card{id = "courts", era = 1, ap = 2, title = "Bashir Gemayel courts Israel", date = "Summer 1982",
     text = "The Lebanese Forces commander meets Israeli leaders while his rivals accuse him of collaboration.",
     opts = {
        {label = "Confront him", fx = "Lebanese Forces unrest +1, Murabitun/LNM unrest -1.", ai = 1,
         run = function() unrest("LF", 1); unrest("LNM", -1) end},
        {label = "Bring him into the government", fx = "Lebanese Forces unrest -1. Druze PSP and Murabitun/LNM unrest +1.", ai = 2,
         run = function() unrest("LF", -1); unrest("PSP", 1); unrest("LNM", 1) end}}}
card{id = "bashir", era = 1, ap = 2, title = "Bashir Gemayel elected President", date = "23 August 1982",
     text = "Parliament elects the Lebanese Forces commander, with many Muslim deputies staying away.",
     fx = "Lebanese Forces unrest -1. Amal and Murabitun/LNM unrest +1.",
     run = function() S.flags.bashir = true; unrest("LF", -1); unrest("AMAL", 1); unrest("LNM", 1) end}
card{id = "bashird", era = 1, ap = 1, title = "Bashir Gemayel assassinated", date = "14 September 1982",
     text = "A bomb destroys the Phalange headquarters in Achrafieh, killing the president-elect nine days before he was due to take office. Israeli troops move into West Beirut.",
     fx = "Lebanese Forces unrest +2 (+1 if he was never elected). Morale -1. The Coastal army advances 1, but cannot enter Beirut on this card.",
     run = function()
        unrest("LF", S.flags.bashir and 2 or 1); add("lmor", -1)
        if S.p.COAST > 1 then advance("COAST", 1) else log("Israeli troops push into West Beirut's outskirts but the city holds.") end
     end}
card{id = "irgc", era = 1, ap = 2, title = "Revolutionary Guards in Baalbek", date = "July 1982",
     text = "Iranian Revolutionary Guards arrive in the Bekaa through Syria and begin training Lebanese Shia volunteers.",
     fx = "Lebanese Forces unrest +1. A later card about the Islamic Resistance becomes stronger.",
     run = function() S.flags.iran = true; unrest("LF", 1) end}

-- ERA II: Occupation
card{id = "amin", era = 2, fixed = 1, ap = 3, title = "Amin Gemayel elected President", date = "21 September 1982",
     text = "Bashir's elder brother is elected with far wider support, promising to rebuild the state and its army.",
     fx = "Lebanese Army unrest -1. Morale +1.", run = function() unrest("LAF", -1); add("lmor", 1) end}
card{id = "mnf", era = 2, fixed = 2, ap = 2, title = "The Multinational Force returns", date = "29 September 1982",
     text = "American, French and Italian troops return to Beirut, later joined by a British contingent.",
     fx = "Beirut is protected until the force leaves (Era III). US Pressure +1.", run = function() S.mnf = true; add("us", 1) end}
card{id = "lnrf", era = 2, ap = 2, title = "The National Resistance Front", date = "16 September 1982",
     text = "Leftist and nationalist parties call for armed resistance against the occupation of Lebanese territory.",
     fx = "Resistance +1: offensives against armies at the gold ring or deeper get +1.", run = function() add("res", 1) end}
card{id = "protest", era = 2, ap = 2, title = "Mass protest in Tel Aviv", date = "25 September 1982",
     text = "Hundreds of thousands of Israelis rally in Tel Aviv demanding an inquiry into the war.",
     fx = "Israeli Resolve -1.", run = function() add("resv", -1) end}
card{id = "kahan", era = 2, ap = 2, title = "The Kahan Commission reports", date = "February 1983",
     text = "Israel's inquiry into the Sabra and Shatila massacre finds Defence Minister Ariel Sharon personally responsible for failing to prevent it. He leaves the defence ministry.",
     fx = "Israeli Resolve -1. US Pressure +1.", run = function() add("resv", -1); add("us", 1) end}
card{id = "may17", era = 2, ap = 2, title = "The 17 May Agreement", date = "17 May 1983",
     text = "US-brokered talks produce an agreement ending the state of war, with security arrangements in the south. Israel's withdrawal is tied to Syria's.",
     opts = {
        {label = "Sign it", fx = "US Pressure +2, Syrian Dependency -1. Druze PSP, Amal and Murabitun/LNM unrest +1.", ai = 1,
         run = function() S.flags.may17 = true; add("us", 2); add("dep", -1); unrest("PSP", 1); unrest("AMAL", 1); unrest("LNM", 1) end},
        {label = "Refuse to sign", fx = "Syrian Dependency +1, US Pressure -1, Lebanese Forces unrest +1.", ai = 2,
         run = function() add("dep", 1); add("us", -1); unrest("LF", 1) end}}}
card{id = "nsf", era = 2, ap = 1, title = "The National Salvation Front", date = "July 1983",
     text = "Walid Jumblatt, Rashid Karami and Suleiman Frangieh form an opposition front backed by Damascus.",
     fx = "Syrian Dependency +1. Druze PSP unrest +1.", run = function() add("dep", 1); unrest("PSP", 1) end}
card{id = "mountain", era = 2, ap = 2, title = "The Mountain War", date = "September 1983",
     text = "The IDF pulls out of the Chouf, and the Druze PSP and the Lebanese Forces fight for the mountains it leaves.",
     fx = "If the Mountain army is at Jezzine or closer to Beirut, it falls back to Nabatieh. Druze PSP and Lebanese Forces unrest +1. Morale -1.",
     run = function() while S.p.MOUNT < 4 do pushBack("MOUNT", 1, "withdrawal from the Chouf") end; unrest("PSP", 1); unrest("LF", 1); add("lmor", -1) end}
card{id = "awali", era = 2, ap = 2, title = "Back to the Awali", date = "September 1983",
     text = "Israel shortens its lines to the Awali river north of Sidon.",
     fx = "If the Coastal army is at Damour or closer to Beirut, it falls back to Sidon. Israeli Resolve +1.",
     run = function() while S.p.COAST < 3 do pushBack("COAST", 1, "pull-back to the Awali") end; add("resv", 1) end}
card{id = "soviet", era = 2, ap = 2, title = "Soviet resupply of Syria", date = "Late 1982",
     text = "Moscow replaces Syria's losses and sends modern air-defence systems with Soviet crews.",
     fx = "Bekaa offensives +1 for the rest of the game. Syrian Dependency +1.", run = function() S.flags.soviet = true; add("dep", 1) end}
card{id = "reserv", era = 2, ap = 2, title = "Reservists protest", date = "1983",
     text = "Israeli reservists back from Lebanon campaign against the war, and some refuse to serve there again.",
     fx = "Israeli Resolve -1.", run = function() add("resv", -1) end}
card{id = "infl", era = 2, ap = 2, title = "Israel's economic crisis", date = "October 1983",
     text = "Inflation heads towards several hundred percent a year, and the bank shares crash shakes confidence in the government.",
     fx = "Israeli Resolve -1.", run = function() add("resv", -1) end}
card{id = "chouf", era = 2, ap = 1, title = "Clashes in the Chouf", date = "1983",
     text = "Druze and Lebanese Forces militias fight for the mountain villages.",
     fx = "Druze PSP and Lebanese Forces unrest +1.", run = function() unrest("PSP", 1); unrest("LF", 1) end}
card{id = "gulf", era = 2, ap = 3, title = "Gulf aid", date = "1982-1983",
     text = "Saudi Arabia and the Gulf states pledge money for relief and reconstruction.",
     fx = "Funds +3.", run = function() add("fund", 3) end}
card{id = "sweeps", era = 2, ap = 1, title = "IDF sweeps in the south", date = "1983",
     text = "Israeli units search villages and detain suspected fighters.",
     fx = "The deepest Israeli army (not one next to Beirut) advances 1. Morale -1.",
     run = function()
        local best, bp = nil, 99
        for _, f in ipairs(FRONTS) do if S.p[f.id] < bp and S.p[f.id] > 1 then best, bp = f.id, S.p[f.id] end end
        if best then advance(best, 1) end
        add("lmor", -1)
     end}

-- ERA III: Withdrawal
card{id = "feb6", era = 3, fixed = 1, ap = 2, title = "Uprising in West Beirut", date = "6 February 1984",
     text = "Amal and PSP fighters take West Beirut. Muslim army units refuse to fight them, and the Multinational Force prepares to leave.",
     fx = "Lebanese Army unrest +2. Amal and Druze PSP unrest -1. The Multinational Force leaves.",
     run = function() unrest("LAF", 2); unrest("AMAL", -1); unrest("PSP", -1); S.mnf = false end}
card{id = "abrog", era = 3, ap = 2, title = "The 17 May Agreement is cancelled", date = "5 March 1984",
     text = "Under Syrian pressure the government cancels the agreement.",
     fx = "If it was signed: Syrian Dependency +1, Amal and Druze PSP unrest -1. Otherwise Murabitun/LNM unrest -1.",
     run = function() if S.flags.may17 then add("dep", 1); unrest("AMAL", -1); unrest("PSP", -1) else unrest("LNM", -1) end end}
card{id = "lausanne", era = 3, ap = 2, title = "The Lausanne conference", date = "March 1984",
     text = "The leaders of the factions meet in Switzerland for national reconciliation talks.",
     fx = "The two most restless factions each lose 1 unrest.",
     run = function()
        local done = {}
        for _ = 1, 2 do
            local best, bv = nil, -1
            for _, id in ipairs(FACTION_ORDER) do if not S.revolted[id] and not done[id] and S.unrest[id] > bv then best, bv = id, S.unrest[id] end end
            if best then done[best] = true; unrest(best, -1) end
        end
     end}
card{id = "amalt", era = 3, ap = 2, title = "Amal turns against the occupation", date = "1984",
     text = "Shia villagers who first welcomed the end of PLO rule in the south turn against the Israeli presence.",
     fx = "Amal unrest -1. Resistance +1.", run = function() unrest("AMAL", -1); add("res", 1) end}
card{id = "islres", era = 3, ap = 2, title = "The Islamic Resistance", date = "1984-1985",
     text = "New Iranian-backed Shia groups attack Israeli forces in the south.",
     fx = "Israeli Resolve -1. If the Revolutionary Guards came in 1982: Resolve -1 more and Lebanese Forces unrest +1.",
     run = function() add("resv", -1); if S.flags.iran then add("resv", -1); unrest("LF", 1) end end}
card{id = "unity", era = 3, ap = 2, title = "A national unity government", date = "September 1984",
     text = "After a deadlocked election, Shimon Peres forms a unity government with Likud, committed to leaving Lebanon.",
     fx = "Israeli Resolve -1.", run = function() add("resv", -1) end}
card{id = "lira", era = 3, ap = 1, title = "The lira slides", date = "1984",
     text = "The Lebanese pound begins to lose value as the state's revenues collapse.",
     fx = "Funds -2.", run = function() add("fund", -2) end}
card{id = "naqoura", era = 3, ap = 2, title = "Talks at Naqoura", date = "November 1984",
     text = "Lebanese and Israeli officers meet under UN auspices to discuss security arrangements for a withdrawal.",
     fx = "US Pressure +1. Israeli Resolve -1.", run = function() add("us", 1); add("resv", -1) end}
card{id = "cabinet", era = 3, ap = 3, title = "Israel's cabinet votes to withdraw", date = "14 January 1985",
     text = "The unity government approves a phased withdrawal to a security zone along the border.",
     fx = "If Israeli Resolve is 3 or less: every army falls back 2, but no further than its gold ring, and Israel stops attacking for the rest of the game. Otherwise Resolve -1.",
     run = function()
        if S.resv <= 3 then
            for _, f in ipairs(FRONTS) do local n = 0 while S.p[f.id] < f.gold and n < 2 do pushBack(f.id, 1, "phased withdrawal"); n = n + 1 end end
            S.withdrawn = true
        else add("resv", -1) end
     end}
card{id = "ironfist", era = 3, ap = 1, title = "The Iron Fist", date = "February 1985",
     text = "As it withdraws, the IDF launches sweeping raids on southern villages suspected of supporting the resistance.",
     fx = "Morale -1. Resistance bonus -1 for the rest of the game. US Pressure +1.",
     run = function() add("lmor", -1); S.flags.ironfist = true; add("us", 1) end}
card{id = "saudi", era = 3, ap = 2, title = "Saudi mediation", date = "1984",
     text = "Saudi envoys broker local truces between the factions.",
     fx = "The most restless faction loses 1 unrest. Funds +1.",
     run = function()
        local best, bv = nil, -1
        for _, id in ipairs(FACTION_ORDER) do if not S.revolted[id] and S.unrest[id] > bv then best, bv = id, S.unrest[id] end end
        if best then unrest(best, -1) end
        add("fund", 1)
     end}
card{id = "szone", era = 3, final = true, ap = 0, title = "The security zone", date = "June 1985",
     text = "The last Israeli units pull back to a strip of southern Lebanon held with the South Lebanon Army. The war of 1982 is over.",
     fx = "The game ends. Minor victory if every Israeli army is at its gold ring or further back; otherwise defeat.",
     run = function() end}

function buildDeck()
    local deck = {}
    for era = 1, 3 do
        local fixed, rest, final = {}, {}, nil
        for _, id in ipairs(ORDER) do
            local c = CARDS[id]
            if c.era == era then
                if c.final then final = id elseif c.fixed then fixed[c.fixed] = id else table.insert(rest, id) end
            end
        end
        for i = #rest, 2, -1 do local j = math.random(1, i); rest[i], rest[j] = rest[j], rest[i] end
        for _, id in ipairs(fixed) do table.insert(deck, id) end
        for _, id in ipairs(rest) do table.insert(deck, id) end
        if final then table.insert(deck, final) end
    end
    return deck
end

----------------------------------------------------------------- turn flow
function startGame(diff)
    local g, fl = S.guids, S.flip
    S = freshState()
    S.guids, S.flip = g, fl
    S.diff = diff or "normal"
    if S.diff == "easy" then S.lmor = 8; S.fund = 5; S.resv = 8; S.us = 2
    elseif S.diff == "hard" then S.lmor = 6; S.fund = 3; S.resv = 10 end
    S.deck = buildDeck()
    log("The war begins. Difficulty: " .. S.diff .. ".", false)
    if not HEADLESS then pcall(rebuildCards) end
    S.stage = "draw"
    if HEADLESS then drawCard() end
end

function drawCard()
    if S.stage ~= "draw" then return end
    S.drawn = S.drawn + 1
    local id = S.deck[S.drawn]
    S.card = id
    local c = CARDS[id]
    S.cardLog = {}
    S.init = ""
    S.used = {}
    if c.era ~= S.era then
        S.era = c.era
        log("ERA " .. ({"I: INVASION", "II: OCCUPATION", "III: WITHDRAWAL"})[S.era] .. " BEGINS. Syrian units rotate home: Dependency -2.")
        add("dep", -2)
    end
    log("CARD - " .. c.title .. " (" .. c.date .. ")")
    if not HEADLESS then
        pcall(placeDrawn, id)
        broadcastToAll("Event card: " .. c.title .. " (" .. c.date .. ")", {0.95, 0.85, 0.6})
    end
    if c.opts then
        S.stage = "choice"
        if HEADLESS then chooseOption(aiOption(c)) end
        return
    end
    c.run()
    afterCard()
end

function chooseOption(i)
    if S.stage ~= "choice" then return end
    local c = CARDS[S.card]
    local o = c.opts[i]
    log("Chose: " .. o.label .. ".")
    o.run()
    afterCard()
end

function afterCard()
    local c = CARDS[S.card]
    checkEnd()
    if S.result then return finish() end
    if c.final then S.result = finalResult(); return finish() end
    initiativePhase()
    checkEnd()
    if S.result then return finish() end
    S.ap = cardAP(c)
    S.stage = "act"
    if HEADLESS then lebAITurn(); endTurn() end
end

function aiOption(c)
    local best, bi = -1, 1
    for i, o in ipairs(c.opts) do local sc = o.ai + math.random() * 0.6 if sc > best then best, bi = sc, i end end
    return bi
end

function endTurn()
    if S.result then return finish() end
    S.cardLog = {}
    if S.fund <= 0 then add("lmor", -1); log("The army goes unpaid (Morale -1).")
    else add("fund", -1) end
    if S.era >= 2 and not S.withdrawn and depth() >= 9 then add("resv", -1); log("Holding so much of Lebanon costs Israel: Resolve -1.") end
    if S.dep >= 7 then unrest("LF", 1) end
    for _, id in ipairs(FACTION_ORDER) do
        if not S.revolted[id] and S.unrest[id] >= 5 then
            S.revolted[id] = true; add("lmor", (id == "LNM") and -2 or -1)
            log("THE " .. string.upper(FACTION_INFO[id].name) .. " REVOLT against the government. Morale -" .. ((id == "LNM") and 2 or 1) .. ".")
        end
    end
    if S.mnfT > 0 then S.mnfT = S.mnfT - 1 end
    if S.freeze > 0 then S.freeze = S.freeze - 1 end
    if S.resv <= 0 then
        for _, f in ipairs(FRONTS) do local n = 0 while S.p[f.id] < f.gold and n < 2 do pushBack(f.id, 1, "Israel pulls back"); n = n + 1 end end
        S.resv = 5
        log("ISRAEL'S WILL BREAKS. Every army pulls back up to 2 spaces, no further than its border strip. Resolve resets to 5.")
    end
    checkEnd()
    if S.result then return finish() end
    S.stage = "draw"
    if HEADLESS then drawCard() end
end

function checkEnd()
    if S.result then return end
    if citiesTaken() >= 2 then S.result = "rump_isr"
    elseif S.lmor <= 0 or revolts() >= 3 then S.result = "collapse"
    elseif S.dep >= 10 then S.result = "protect" end
end

function finalResult()
    for _, f in ipairs(FRONTS) do if S.p[f.id] < f.gold then return "occupied" end end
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

----------------------------------------------------------------- simple player (used for testing)
function threat(f)
    local p = S.p[f.id]
    if p >= #f.spaces then return 0 end
    local w = ({0, 6, 3, 2, 1.2, 1, 0.6, 0.5, 0.4})[p + 1] or 0.3
    if f.id == "BEKAA" and S.freeze > 0 then w = w * 0.2 end
    local share = ({COAST = 0.45, MOUNT = 0.35, BEKAA = 0.2})[f.id]
    return w * share
end

function lebAIChoose()
    if S.lmor <= 4 and canDo("rally") then return "rally" end
    if S.fund <= 1 and canDo("loans") then return "loans" end
    for _, id in ipairs(FACTION_ORDER) do
        if not S.revolted[id] and S.unrest[id] >= 4 then
            if canDo("concede", id) then return "concede", id end
            if S.lmor >= 5 and canDo("repress", id) then return "repress", id end
        end
    end
    if canDo("evac") and S.p.COAST <= 1 and not beirutProtected() then return "evac" end
    local bf, bt = nil, 0
    for _, f in ipairs(FRONTS) do local t = threat(f) if not S.brig[f.id] and t > bt then bf, bt = f, t end end
    if bf and bt >= 1 and S.dep <= 5 and canDo("brigade", bf.id) then return "brigade", bf.id end
    if S.us < 4 and S.p.COAST <= 2 and canDo("appeal") then return "appeal" end
    local of, oc = nil, 0
    for _, f in ipairs(FRONTS) do
        if canDo("offensive", f.id) then
            local c = offChance(f) + threat(f) * 0.15
            if S.p[f.id] >= f.gold then c = c - 0.2 end
            if c > oc then of, oc = f, c end
        end
    end
    if of and oc >= 0.4 then return "offensive", of.id end
    for _, id in ipairs(FACTION_ORDER) do
        if not S.revolted[id] and S.unrest[id] >= 3 and S.fund >= 2 and canDo("concede", id) then return "concede", id end
    end
    if canDo("loans") and S.fund <= 4 then return "loans" end
    if of and oc >= 0.25 then return "offensive", of.id end
    if S.lmor <= 6 and canDo("rally") then return "rally" end
    return nil
end

function lebAITurn()
    local guard = 0
    while S.stage == "act" and S.ap > 0 and guard < 12 and not S.result do
        guard = guard + 1
        local a, arg = lebAIChoose()
        if not a then break end
        if not doAction(a, arg) then break end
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
        if not boardIntact() then buildBoard()
        else placeMarkers(true); if not cardsPresent() then pcall(rebuildCards) end end
        setupNotebook()
        refreshUI()
    end, 20)
end

----------------------------------------------------------------- TTS: board
function obj(g) if g == nil or g == "" then return nil end return getObjectFromGUID(g) end

function markerKeys()
    local t = {"ERA"}
    for _, f in ipairs(FRONTS) do table.insert(t, "A_" .. f.id) end
    for _, tr in ipairs(TRACKS) do table.insert(t, tr[1]) end
    for _, id in ipairs(FACTION_ORDER) do table.insert(t, id) end
    return t
end

function boardIntact()
    if not S.guids or not S.guids.board then return false end
    if obj(S.guids.board) == nil then return false end
    for _, k in ipairs(markerKeys()) do if obj(S.guids[k]) == nil then return false end end
    return true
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
        ColorDiffuse = {r = 1, g = 1, b = 1}, Locked = true, Grid = false, Snap = false, Tooltip = false, Nickname = name or "",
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
    S.guids.board = spawnTile(ART_BASE .. "LB_board_v2.jpg", {0, BOARD_Y, 0}, BOARD_W, BOARD_H, "Cedars Under Fire", rot)
    for _, k in ipairs(markerKeys()) do
        local url, size, name
        if string.sub(k, 1, 2) == "A_" then
            url = ART_BASE .. "LB_army_" .. string.sub(k, 3) .. ".png"; size = 1.4; name = "Israeli army: " .. front(string.sub(k, 3)).name
        else
            url = ART_BASE .. "LB_m_" .. k .. ".png"; size = 0.85; name = k
        end
        S.guids[k] = spawnToken(url, markerPos(k), size, name)
    end
    Wait.time(function() placeMarkers(true) end, 7)
    pcall(rebuildCards)
end

----------------------------------------------------------------- TTS: event cards on the table
CARD_FACE = {ART_BASE .. "LB_cards_1.jpg", ART_BASE .. "LB_cards_2.jpg"}
CARD_BACK = ART_BASE .. "LB_card_back.jpg"
CARD_SCALE = 2.0
SPOT = {deck = {-26.5, 9}, cur = {-26.5, 0}, discard = {-26.5, -9}}

function spotPos(name, lift) local q = SPOT[name]; return {q[1] * S.flip, BOARD_Y + (lift or 0.4), q[2] * S.flip} end
function cardRot(faceUp) return {0, (S.flip == 1) and 180 or 0, faceUp and 0 or 180} end
function cardIndex(id) for i, cid in ipairs(ORDER) do if cid == id then return i end end end
function customDeck()
    local t = {}
    for k = 1, 2 do
        t[tostring(k)] = {FaceURL = CARD_FACE[k], BackURL = CARD_BACK, NumWidth = 7, NumHeight = 3, BackIsHidden = true, UniqueBack = false, Type = 0}
    end
    return t
end
function cardDesc(c)
    if c.opts then return c.text .. "\n\nA. " .. c.opts[1].label .. ": " .. c.opts[1].fx .. "\nB. " .. c.opts[2].label .. ": " .. c.opts[2].fx end
    return c.text .. "\n\n" .. c.fx
end
function cardData(id, pos, faceUp)
    local i = cardIndex(id)
    local sheet = (i <= 21) and 1 or 2
    local c = CARDS[id]
    local cd = {}
    cd[tostring(sheet)] = customDeck()[tostring(sheet)]
    local r = cardRot(faceUp)
    return {
        Name = "Card", CardID = sheet * 100 + ((i - 1) % 21), Nickname = c.title, Description = cardDesc(c), GMNotes = "cuf:" .. id,
        Transform = {posX = pos[1], posY = pos[2], posZ = pos[3], rotX = r[1], rotY = r[2], rotZ = r[3], scaleX = CARD_SCALE, scaleY = 1, scaleZ = CARD_SCALE},
        ColorDiffuse = {r = 1, g = 1, b = 1}, Locked = false, Tooltip = true, CustomDeck = cd,
    }
end
function deckData(ids, pos, faceUp, name)
    local cards, dids = {}, {}
    for _, id in ipairs(ids) do
        local d = cardData(id, pos, faceUp)
        table.insert(cards, d); table.insert(dids, d.CardID)
    end
    local r = cardRot(faceUp)
    return {
        Name = "Deck", Nickname = name, GMNotes = "cuf:deck", DeckIDs = dids, CustomDeck = customDeck(), ContainedObjects = cards,
        Transform = {posX = pos[1], posY = pos[2], posZ = pos[3], rotX = r[1], rotY = r[2], rotZ = r[3], scaleX = CARD_SCALE, scaleY = 1, scaleZ = CARD_SCALE},
        ColorDiffuse = {r = 1, g = 1, b = 1}, Locked = false, Tooltip = true,
    }
end
function isOurs(o)
    local okN, n = pcall(function() return o.getGMNotes() end)
    if okN and n and string.sub(n, 1, 4) == "cuf:" then return true end
    local okT, t = pcall(function() return o.type end)
    if okT and t == "Deck" then
        local okC, list = pcall(function() return o.getObjects() end)
        if okC and list then
            for _, e in ipairs(list) do if e.gm_notes and string.sub(e.gm_notes, 1, 4) == "cuf:" then return true end end
        end
    end
    return false
end
function cardsPresent()
    for _, o in ipairs(getAllObjects()) do if isOurs(o) then return true end end
    return false
end
function spawnPile(ids, spot, faceUp, name)
    if #ids == 0 then return nil end
    local pos = spotPos(spot)
    local data = (#ids == 1) and cardData(ids[1], pos, faceUp) or deckData(ids, pos, faceUp, name)
    if #ids == 1 then data.Nickname = CARDS[ids[1]].title end
    local o = spawnObjectData({data = data})
    return o
end

function rebuildCards()
    for _, o in ipairs(getAllObjects()) do if isOurs(o) then pcall(function() o.destruct() end) end end
    local deckIds = {}
    if S.stage == "setup" or #S.deck == 0 then
        for _, id in ipairs(ORDER) do table.insert(deckIds, id) end
    else
        for i = S.drawn + 1, #S.deck do table.insert(deckIds, S.deck[i]) end
    end
    local played = {}
    for i = 1, S.drawn - 1 do table.insert(played, S.deck[i]) end
    spawnPile(deckIds, "deck", false, "Event deck")
    spawnPile(played, "discard", true, "Played cards")
    if S.card and S.drawn > 0 and S.stage ~= "setup" then
        local o = spawnObjectData({data = cardData(S.card, spotPos("cur"), true)})
        o.setLock(true)
        S.guids.cur = o.getGUID()
    else
        S.guids.cur = nil
    end
end

function placeDrawn(id)
    -- the card that was in play goes to the discard pile
    local prev = obj(S.guids.cur)
    if prev then
        prev.setLock(false)
        prev.setRotation(cardRot(true))
        prev.setPositionSmooth(spotPos("discard", 1.2), false, true)
    end
    S.guids.cur = nil
    local key = "cuf:" .. id
    local function land(o)
        o.setRotation(cardRot(true))
        o.setPositionSmooth(spotPos("cur", 0.25), false, true)
        Wait.time(function() if o ~= nil then pcall(function() o.setLock(true) end) end end, 1.2)
        S.guids.cur = o.getGUID()
    end
    for _, o in ipairs(getAllObjects()) do
        local okN, n = pcall(function() return o.getGMNotes() end)
        if okN and n == key and o.type == "Card" then land(o); return end
    end
    for _, o in ipairs(getAllObjects()) do
        if o.type == "Deck" then
            local okC, list = pcall(function() return o.getObjects() end)
            if okC and list then
                for _, e in ipairs(list) do
                    if e.gm_notes == key or e.nickname == CARDS[id].title then
                        o.takeObject({guid = e.guid, position = spotPos("cur", 0.8), rotation = cardRot(true), smooth = true,
                                      callback_function = function(t) pcall(land, t) end})
                        return
                    end
                end
            end
        end
    end
    -- not on the table any more: make a fresh copy in the play spot
    local o = spawnObjectData({data = cardData(id, spotPos("cur"), true)})
    o.setLock(true)
    S.guids.cur = o.getGUID()
end

function markerPos(k)
    if k == "ERA" then local c = COORDS.eras[S.era]; return uvToWorld(c[1], c[2], 0.35) end
    if string.sub(k, 1, 2) == "A_" then
        local f = front(string.sub(k, 3))
        local list = COORDS.fronts[f.id]
        local p = S.p[f.id]
        local c
        if p >= #list then c = {list[#list][1] + 0.018, list[#list][2] + 0.03} else c = list[p + 1] end
        if p == 0 then
            local off = ({COAST = {-0.014, 0.02}, MOUNT = {0.014, 0.02}, BEKAA = {0.02, -0.005}})[f.id]
            c = {c[1] + off[1], c[2] + off[2]}
        end
        return uvToWorld(c[1], c[2], 0.4)
    end
    local list, val
    if COORDS.tracks[k] then list = COORDS.tracks[k]; val = S[string.lower(k)] else list = COORDS.factions[k]; val = S.unrest[k] end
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
                if string.sub(k, 1, 2) == "A_" then
                    local f = front(string.sub(k, 3))
                    local m = lebMods(f)
                    o.setName("Israeli army, " .. f.name .. ": " .. posName(f))
                    o.setDescription("Strength " .. israeliStrength(f) .. ". Your offensive: d6 " .. ((m >= 0) and "+" or "") .. m .. ", success " .. pct(offChance(f)) .. ".")
                end
                if S.revolted[k] then o.setName(k .. " (IN REVOLT)") end
            end)
        end
    end
end

----------------------------------------------------------------- TTS: notebook
function setupNotebook()
    pcall(function()
        local tabs = Notes.getNotebookTabs()
        local haveRules, haveChron = false, false
        for _, t in ipairs(tabs) do
            if t.title == "Cedars - Rules" then haveRules = true; Notes.editNotebookTab({index = t.index, body = RULES_TEXT}) end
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
            if t.title == "Cedars - Chronicle" then Notes.editNotebookTab({index = t.index, body = table.concat(S.chron, "\n")}) end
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
    show("overPanel", st == "over" and not S.hideOver)
    for _, d in ipairs({"easy", "normal", "hard"}) do
        setAttr("diff_" .. d, "colors", (S.diff == d) and "#1C6B37|#2A8A4A|#14502A|#333333" or "#2A3038|#3D4756|#1B1F24|#15171A")
    end
    if st == "setup" then return end
    local era = ({"I Invasion", "II Occupation", "III Withdrawal"})[S.era]
    setText("statusText", "CARD " .. S.drawn .. "/" .. #S.deck .. "  ERA " .. era .. "  |  Morale " .. S.lmor .. "  Funds " .. S.fund ..
        "  Syrian Dependency " .. S.dep .. "  US Pressure " .. S.us .. "  Israeli Resolve " .. S.resv .. "  Resistance " .. S.res ..
        "  |  Actions left " .. ((st == "act") and S.ap or 0))
    local c = S.card and CARDS[S.card]
    setText("curCard", c and ("Card in play: <b>" .. c.title .. "</b> (" .. c.date .. "), " .. c.ap .. " action" .. (c.ap == 1 and "" or "s")) or "No card drawn yet: press DRAW CARD.")
    setText("curInit", (S.init ~= "" and S.init or "-") .. "   Actions left: " .. ((st == "act") and S.ap or 0))
    show("drawBtn", st ~= "choice"); show("endBtn", st ~= "choice")
    show("cOpt1", st == "choice"); show("cOpt2", st == "choice")
    enable("drawBtn", st == "draw")
    enable("endBtn", st == "act")
    if st == "choice" and c then
        setText("cOpt1", "A. " .. c.opts[1].label); setAttr("cOpt1", "tooltip", c.opts[1].fx)
        setText("cOpt2", "B. " .. c.opts[2].label); setAttr("cOpt2", "tooltip", c.opts[2].fx)
        setText("curInit", "Choose A or B (hover for effects; the card on the table shows them too).")
    end
    for _, f in ipairs(FRONTS) do
        local id = f.id
        local mods, why = lebMods(f)
        local tags = {}
        if S.brig[id] then table.insert(tags, "Syrian brigade") end
        if id == "BEKAA" and S.freeze > 0 then table.insert(tags, "ceasefire " .. S.freeze) end
        if S.p[id] == 1 then table.insert(tags, beirutProtected() and "BEIRUT PROTECTED" or "BEIRUT IN DANGER") end
        setText("fr_" .. id, "<b>" .. f.name .. "</b>  army at <b>" .. posName(f) .. "</b> (" .. S.p[id] .. ")" .. (#tags > 0 and ("  [" .. table.concat(tags, ", ") .. "]") or ""))
        setText("fi_" .. id, "Israeli strength " .. israeliStrength(f) .. "  |  your modifiers " .. ((mods >= 0) and "+" or "") .. mods .. (why ~= "" and (" (" .. why .. ")") or ""))
        setText("off_" .. id, "Offensive " .. pct(offChance(f)))
        enable("off_" .. id, (canDo("offensive", id)))
        enable("brig_" .. id, (canDo("brigade", id)))
    end
    for _, id in ipairs(FACTION_ORDER) do
        local v = S.unrest[id]
        setText("fa_" .. id, "<b>" .. FACTION_INFO[id].name .. "</b>  " .. (S.revolted[id] and "IN REVOLT" or ("unrest " .. v .. "/5  [" .. string.rep("#", v) .. string.rep("-", 5 - v) .. "]")))
        setAttr("fa_" .. id, "tooltip", FACTION_INFO[id].eff)
        enable("con_" .. id, (canDo("concede", id)))
        enable("rep_" .. id, (canDo("repress", id)))
    end
    for _, k in ipairs({"appeal", "loans", "rally", "evac"}) do enable("btn_" .. k, (canDo(k))) end
    setText("ploText", S.plo and "PLO in Beirut: +1 to Coast and Mountain offensives." or "The PLO has left Lebanon.")
    local lines = {}
    for i = math.max(1, #S.log - 13), #S.log do table.insert(lines, S.log[i]) end
    setText("logText", table.concat(lines, "\n"))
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
    if id == "newBtn" then local g, fl = S.guids, S.flip; S = freshState(); S.guids, S.flip = g, fl; pcall(rebuildCards); refreshUI(); placeMarkers(false); return end
    if id == "cardsBtn" or id == "cardsBtn2" then pcall(rebuildCards); return end
    if id == "drawBtn" then drawCard(); refreshUI(); updateChronicle(); return end
    if id == "cOpt1" or id == "cOpt2" then chooseOption(id == "cOpt1" and 1 or 2); refreshUI(); updateChronicle(); return end
    if id == "endBtn" then if S.stage == "act" then endTurn(); refreshUI(); updateChronicle() end; return end
    local ok, msg
    local act, arg = string.match(id, "^(%a+)_(%a+)$")
    if act == "off" then ok, msg = doAction("offensive", arg)
    elseif act == "brig" then ok, msg = doAction("brigade", arg)
    elseif act == "con" then ok, msg = doAction("concede", arg)
    elseif act == "rep" then ok, msg = doAction("repress", arg)
    elseif act == "btn" then ok, msg = doAction(arg) end
    if ok == false and msg then broadcastToColor(msg, player.color, {1, 0.6, 0.5}) end
    if S.result and S.stage ~= "over" then finish() end
    refreshUI()
end
