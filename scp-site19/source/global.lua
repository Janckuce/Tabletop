--[[
    SCP: SITE-19 LOCKDOWN
    A cooperative containment game for Tabletop Simulator (1-6 players).
    Version 1.0

    Based on the SCP Foundation (https://scp-wiki.wikidot.com), whose
    content is licensed CC BY-SA 3.0. The original SCP articles belong to
    their respective authors. This game's rules, text and script are
    likewise released under CC BY-SA 3.0.

    Everything on the table is built from Tabletop Simulator's built-in
    objects, so no external images are needed and every player who joins
    sees the same thing.
]]

VERSION      = "1.2.2"
ANOM_DELAY   = 1.1      -- seconds between SCP activations
NAME_FONT    = 30       -- room-name label size  (tweak if labels look too big/small)
INFO_FONT    = 22       -- room-info label size
SPACING      = 4.6      -- distance between room centres

-- Art pack (hosted on GitHub so every player in a multiplayer game can load it).
-- Set USE_ART_DEFAULT = false, or press "Art pack" on the setup screen, for the built-in look.
ART_BASE        = "https://raw.githubusercontent.com/Janckuce/Tabletop/main/scp-site19/art/"
USE_ART_DEFAULT = true
ART_TILE_ROT_Y  = 180    -- turn floor art 180 degrees if room names ever show upside down
TILE         = 4.2      -- room tile width

----------------------------------------------------------------------
-- DATA
----------------------------------------------------------------------
DIFFS = {
    easy   = {name = "Easy",   si = 16, target = 4, breaches = 2, rounds = 14, alert = 1},
    normal = {name = "Normal", si = 17, target = 5, breaches = 3, rounds = 13, alert = 1},
    keter  = {name = "Keter",  si = 16, target = 6, breaches = 3, rounds = 12, alert = 2},
}

ROOMS = {
    {id="gateA",  name="Gate A",             label="GATE A",             c=0, r=0, zone="EZ",  clr=1, gate=true},
    {id="admin",  name="Admin Offices",      label="ADMIN\nOFFICES",      c=1, r=0, zone="EZ",  clr=1, search=2, loot="office"},
    {id="hall",   name="Entrance Hall",      label="ENTRANCE\nHALL",      c=2, r=0, zone="EZ",  clr=1},
    {id="seccom", name="Security Command",   label="SECURITY\nCOMMAND",   c=3, r=0, zone="EZ",  clr=2, search=2, loot="security", research=true, command=true},
    {id="gateB",  name="Gate B",             label="GATE B",             c=4, r=0, zone="EZ",  clr=1, gate=true},
    {id="classd", name="Class-D Cells",      label="CLASS-D\nCELLS",      c=0, r=1, zone="LCZ", clr=1, search=1, loot="classd"},
    {id="c173",   name="SCP-173 Chamber",    label="SCP-173\nCHAMBER",    c=1, r=1, zone="LCZ", clr=2, chamber="173"},
    {id="lczcp",  name="LCZ Checkpoint",     label="LCZ\nCHECKPOINT",     c=2, r=1, zone="LCZ", clr=2, checkpoint=true},
    {id="armory", name="Armory",             label="ARMORY",             c=3, r=1, zone="LCZ", clr=3, search=2, loot="armory"},
    {id="c999",   name="SCP-999 Chamber",    label="SCP-999\nCHAMBER",    c=4, r=1, zone="LCZ", clr=2, chamber="999"},
    {id="medbay", name="Medical Bay",        label="MEDICAL\nBAY",        c=0, r=2, zone="LCZ", clr=1, search=2, loot="medical"},
    {id="lab",    name="Research Lab",       label="RESEARCH\nLAB",       c=1, r=2, zone="LCZ", clr=2, search=2, loot="lab", research=true},
    {id="hczcp",  name="HCZ Checkpoint",     label="HCZ\nCHECKPOINT",     c=2, r=2, zone="HCZ", clr=3, checkpoint=true},
    {id="c939",   name="SCP-939 Pen",        label="SCP-939\nPEN",        c=3, r=2, zone="HCZ", clr=3, chamber="939"},
    {id="server", name="Server Room",        label="SERVER\nROOM",        c=4, r=2, zone="HCZ", clr=4, search=2, loot="server", research=true},
    {id="c049",   name="SCP-049 Chamber",    label="SCP-049\nCHAMBER",    c=0, r=3, zone="HCZ", clr=3, chamber="049"},
    {id="c096",   name="SCP-096 Cell",       label="SCP-096\nCELL",       c=1, r=3, zone="HCZ", clr=3, chamber="096"},
    {id="silo",   name="Alpha Warhead Silo", label="ALPHA WARHEAD\nSILO", c=2, r=3, zone="HCZ", clr=5, silo=true},
    {id="c106",   name="SCP-106 Chamber",    label="SCP-106\nCHAMBER",    c=3, r=3, zone="HCZ", clr=4, chamber="106"},
    {id="c682",   name="SCP-682 Chamber",    label="SCP-682\nCHAMBER",    c=4, r=3, zone="HCZ", clr=4, chamber="682"},
}

EDGES = {
    {"gateA","admin"}, {"admin","hall"}, {"hall","seccom"}, {"seccom","gateB"},
    {"hall","lczcp"},
    {"classd","c173"}, {"c173","lczcp"}, {"lczcp","armory"}, {"armory","c999"},
    {"classd","medbay"}, {"c173","lab"}, {"lczcp","hczcp"},
    {"medbay","lab"}, {"lab","hczcp"}, {"hczcp","c939"}, {"c939","server"},
    {"hczcp","silo"}, {"c939","c106"}, {"server","c682"},
    {"c049","c096"}, {"c096","silo"}, {"silo","c106"}, {"c106","c682"},
}

ROLES = {
    {key="field",    name="Field Agent",            color={r=0.85,g=0.20,b=0.20}, hex="#E05050", hp=5, actions=4, clr=2, intel=0, dice=0,
     short="4 actions per turn", desc="Field Agent: takes 4 actions per turn instead of 3."},
    {key="research", name="Researcher",             color={r=0.25,g=0.50,b=0.95}, hex="#6A9AFF", hp=4, actions=3, clr=3, intel=2, dice=0,
     short="+1 Intel when researching", desc="Researcher: Research gives +1 extra Intel. Starts with Level-3 clearance and 2 Intel. 4 HP."},
    {key="security", name="Security Officer",       color={r=0.20,g=0.75,b=0.30}, hex="#4CC864", hp=5, actions=3, clr=3, intel=0, dice=1,
     short="+1 die, Lockdown at checkpoints", desc="Security Officer: +1 Suppress die. May trigger Lockdown from a Checkpoint as well as Security Command. Starts with Level-3 clearance."},
    {key="contain",  name="Containment Specialist", color={r=0.95,g=0.80,b=0.20}, hex="#F2CC33", hp=5, actions=3, clr=2, intel=1, dice=0,
     short="+2 to Contain, costs 1 less Intel", desc="Containment Specialist: +2 to Containment rolls and Containment costs 1 less Intel. Starts with 1 Intel."},
    {key="medic",    name="Medical Officer",        color={r=0.95,g=0.95,b=0.95}, hex="#F0F0F0", hp=5, actions=3, clr=2, intel=0, dice=0, medkits=1,
     short="Treat: heal 2 without items", desc="Medical Officer: Treat an agent in your room for 2 HP (revives Downed agents) without using items. Starts with a Medkit."},
    {key="mtf",      name="MTF Operative",          color={r=0.60,g=0.30,b=0.85}, hex="#B070F0", hp=7, actions=3, clr=3, intel=0, dice=2,
     short="7 HP, +2 Suppress dice", desc="MTF Operative (Epsilon-11 'Nine-Tailed Fox'): 7 HP, +2 Suppress dice. Starts with Level-3 clearance."},
}

SCPS = {
    {id="173", name="SCP-173", nick="The Sculpture",          class="Euclid", chamber="c173", move=2, dmg=3, res=3, diff=6, cost=2,
     fig="rpg_GOLEM", height=1.7, color={r=0.80,g=0.62,b=0.45},
     text="Moves 2. Deals 3 to a LONE agent in its room. Cannot attack while 2+ agents share its room (someone is always looking). Containment needs 2+ agents present."},
    {id="096", name="SCP-096", nick="The Shy Guy",            class="Euclid", chamber="c096", move=3, dmg=4, res=4, diff=6, diffRage=9, cost=2,
     fig="rpg_GHOUL", height=1.7, color={r=0.92,g=0.90,b=0.85},
     text="Dormant: does not move. It becomes ENRAGED if an agent is in its room during the Anomaly Phase, or if an agent Suppresses or Researches it. Enraged: moves 3 toward its target ignoring Lockdown, deals 4 to the target, then calms down once the target is Downed. Contain at 6+ while dormant, 9+ while enraged (6+ with a Containment Hood)."},
    {id="106", name="SCP-106", nick="The Old Man",            class="Keter",  chamber="c106", move=1, dmg=2, res=5, diff=7, cost=3,
     fig="rpg_MUMMY", height=1.7, color={r=0.30,g=0.26,b=0.20},
     text="Moves 1 and ignores Lockdown. One agent in its room takes 2 and is dragged through the pocket dimension to a random room. Can ONLY be contained from the SCP-106 Chamber (Femur Breaker), wherever it is."},
    {id="049", name="SCP-049", nick="The Plague Doctor",      class="Euclid", chamber="c049", move=1, dmg=2, res=3, diff=6, cost=2,
     fig="rpg_DARKNESS_WARLORD", height=1.8, color={r=0.25,g=0.25,b=0.28},
     text="Moves 1. Deals 2 to one agent in its room. An agent it Downs is 'cured' - killed outright - and Site Integrity drops by 1 more. It also finishes off Downed agents it finds."},
    {id="939", name="SCP-939", nick="With Many Voices",       class="Keter",  chamber="c939", move=2, dmg=2, res=4, diff=7, cost=3,
     fig="rpg_BARGHEST", height=1.4, color={r=0.75,g=0.15,b=0.15},
     text="Moves 2 toward agents within 3 rooms, otherwise prowls randomly. Deals 2 to one agent (3 if that agent is alone)."},
    {id="682", name="SCP-682", nick="Hard-to-Destroy Reptile", class="Keter", chamber="c682", move=1, dmg=2, res=5, diff=7, cost=3,
     fig="rpg_BASILISK", height=2.0, color={r=0.35,g=0.55,b=0.25},
     text="Moves 1. Deals 2 to EVERY agent in its room and smashes through Lockdowns. Must be Stunned before it can be Contained."},
    {id="999", name="SCP-999", nick="The Tickle Monster",     class="Safe",   chamber="c999", move=1, dmg=0, res=1, diff=4, cost=0,
     fig="go_game_piece_white", width=1.0, color={r=1.00,g=0.55,b=0.10},
     text="Harmless and delightful. Wanders 1 room at random. Agents in its room heal 1 each Anomaly Phase. Containing it restores 1 Site Integrity instead of scoring."},
}
SCP_ORDER   = {"173","096","106","049","939","682","999"}
HOSTILE     = {"173","096","106","049","939","682"}

LOOT = {
    office   = {"key3","key3","intel2","intel2","medkit","nothing"},
    security = {"key4","key4","weapon","weapon","intel1"},
    classd   = {"medkit","weapon","ambush","intel1"},
    armory   = {"weapon","weapon","weapon","armor"},
    medical  = {"medkit","medkit","medkit","scp500"},
    lab      = {"intel2","intel2","key3","hood","intel1"},
    server   = {"key5","key5","intel3"},
}

EVENTS = {
    failure   = {n=3, title="CONTAINMENT FAILURE",     text="A random contained hostile SCP breaches its chamber."},
    cascade   = {n=1, title="CASCADE FAILURE",         text="One SCP breaches and the Alert level rises by 1."},
    tesla     = {n=2, title="TESLA GATE SURGE",        text="Agents in the HCZ Checkpoint take 1 damage; SCPs there are Stunned."},
    blackout  = {n=2, title="FACILITY BLACKOUT",       text="Next round every agent has 1 fewer action."},
    mtf       = {n=2, title="MTF EPSILON-11 DEPLOYS",  text="One random loose hostile SCP is Stunned and every active agent heals 1."},
    chaos     = {n=1, title="CHAOS INSURGENCY RAID",   text="Lose 2 Site Integrity unless an agent is in Security Command or at a Gate."},
    riot      = {n=1, title="CLASS-D RIOT",            text="Lose 1 Site Integrity unless an agent is in the Class-D Cells. The cells gain 1 search."},
    supply    = {n=2, title="SUPPLY DROP",             text="Every active agent gains 1 Intel."},
    decon     = {n=1, title="LCZ DECONTAMINATION",     text="At the end of NEXT round, agents in Light Containment take 2 damage and SCPs there are Stunned."},
    quiet     = {n=2, title="QUIET SHIFT",             text="Nothing happens. Enjoy it while it lasts."},
    o5        = {n=1, title="O5 COUNCIL INTERVENTION", text="Site Integrity +1 and the Alert level drops by 1."},
    readings  = {n=2, title="ANOMALOUS READINGS",      text="The Alert level rises by 1."},
    scp079    = {n=1, title="SCP-079 INTRUSION",       text="The Old AI seizes the doors: agents cannot enter Checkpoints next round."},
    wander999 = {n=1, title="SOMETHING ORANGE",        text="SCP-999 slips out to say hello. If it is already loose, agents with it heal 1."},
    medsupply = {n=1, title="MEDICAL RESTOCK",         text="The Medical Bay gains 2 searches."},
    orders    = {n=1, title="SITE DIRECTOR'S ORDERS",  text="The next Containment roll gets +2."},
}
EVENT_ORDER = {"failure","cascade","tesla","blackout","mtf","chaos","riot","supply","decon","quiet","o5","readings","scp079","wander999","medsupply","orders"}

ZONE_TINT = {
    EZ  = {r=0.20, g=0.26, b=0.34},
    LCZ = {r=0.34, g=0.34, b=0.32},
    HCZ = {r=0.32, g=0.17, b=0.15},
}

-- lookup tables
ROOM_BY_ID, ADJ, SCP_DEF, ROLE_DEF = {}, {}, {}, {}
for _, r in ipairs(ROOMS) do ROOM_BY_ID[r.id] = r; ADJ[r.id] = {} end
for _, e in ipairs(EDGES) do
    table.insert(ADJ[e[1]], e[2]); table.insert(ADJ[e[2]], e[1])
end
for _, d in ipairs(SCPS)  do SCP_DEF[d.id] = d end
for _, r in ipairs(ROLES) do ROLE_DEF[r.key] = r end

RULES_TEXT = [[<b>SCP: SITE-19 LOCKDOWN</b>  - a cooperative containment game for 1-6 players

<b>THE SITUATION</b>
A containment breach has hit Site-19. You are Foundation personnel. Re-contain enough anomalies before the site falls apart.

<b>WINNING AND LOSING</b>
- WIN: reach the Containment target (Easy 4, Normal 5, Keter 6; Keter also starts at Alert 2). Every successful Containment of a hostile SCP scores 1, even if it is the same SCP again.
- PYRRHIC VICTORY: arm the Alpha Warhead and get at least one agent out through a Gate before it detonates.
- LOSE: Site Integrity reaches 0, every agent is Downed or dead, or the round limit runs out (the O5 Council detonates the site remotely).

<b>SETUP</b>
Every agent starts in the Entrance Hall with 1 Intel (plus role bonuses). Choose a difficulty and pick agents. Clicking an agent assigns it to you (your seat colour). Solo: take 2-3 agents. Multiplayer: each player claims one or more. Anyone can press START. Unclaimed agents, or agents whose player left, can be driven by anyone. The host can always act.

<b>READING THE BOARD</b>
- Door thresholds and the small badge in each room show the keycard level needed: grey L1, green L2, yellow L3, orange L4, red L5. Green gaps in the outer wall at Gate A and Gate B lead to the surface.
- A room's floor turns red while a hostile SCP is inside. Sealed checkpoints glow amber (doors red); SCP-079's lock turns them purple.
- The active agent glows yellow. Loose SCPs glow red, stunned ones blue, dormant SCP-096 white, SCP-999 orange.
- Hover over agent cards, SCP rows, class buttons, action buttons and pieces on the table for details.

<b>ROUND STRUCTURE</b>
1. AGENT PHASE - each agent in turn takes 3 actions (Field Agent: 4). A lone agent gets +1 action.
2. ANOMALY PHASE - every loose SCP activates in order: 173, 096, 106, 049, 939, 682, 999.
3. END OF ROUND - Site Integrity loss, warhead countdown, Alert rise, Site Event(s).

<b>ACTIONS</b> (use the panel on the right, or drag your pawn to an adjacent room to Move)
- MOVE to a connected room. You need Clearance at least equal to the room's level (L1-L5). Doors always open from the inside: if you are somewhere above your clearance (thanks, SCP-106), you may move to any connected room.
- SEARCH a room that still has searches left: keycards, Intel, medkits, weapons, armour, SCP-500, the Containment Hood... or trouble.
- RESEARCH in the Research Lab, Server Room or Security Command, or by observing a loose SCP in your room: +1 Intel (Researcher +2). Observing SCP-096 enrages it.
- SUPPRESS a loose SCP in your room: roll 1 die, +1 per weapon (max 2), plus role bonus. Every 4+ is a hit. When hits reach the SCP's Resilience it is STUNNED: it skips its next activation and Containment against it gets +2. The stun lasts until the end of the next round's Agent Phase.
- CONTAIN a loose SCP in your room: pay its Intel cost, roll 2d6 + bonuses, and meet its target number. Bonuses: Containment Specialist +2, Stunned +2, +1 per other active agent in the room (max +2), Director's Orders +2. Alert 4+ gives -1. Success sends it back to its chamber and scores 1. Intel is spent even if you fail.
- TREAT / MEDKIT / SCP-500 / REVIVE - heal yourself or an agent in your room. Anyone may Revive a Downed ally in their room to 1 HP without items.
- LOCKDOWN (Security Command; Security Officer also from any Checkpoint), once per round: Checkpoints are sealed to SCPs until the end of next round. SCP-096 (enraged), SCP-106 and SCP-682 ignore it.
- ARM ALPHA WARHEAD (Silo, Clearance L5, 2 actions): it detonates at the end of the 3rd round-end from now.
- EVACUATE (at Gate A or B, warhead armed): the agent leaves the site safely.
- END TURN.

<b>DAMAGE</b>
An agent at 0 HP is DOWNED (Site Integrity -1). Downed agents skip turns and are ignored by SCPs, except SCP-049, who finishes them. Revive them with Treat, a Medkit, SCP-500 or Revive. At the end of each round, a Downed agent with no hostile SCP in their room gets back up with 1 HP.

<b>END OF ROUND</b>
- Site Integrity loss: -1 per loose Keter SCP and -1 per two loose Euclid SCPs.
- Alert rises by 1 at the end of rounds 3, 6, 9 and 12. Alert 4+: draw 2 Site Events and Containment gets -1. Alert 5: SCPs move 1 extra room.
- Draw Site Event(s).

<b>THE ANOMALIES</b>  (see the Dossiers panel)
SCP-173, SCP-096, SCP-106, SCP-049, SCP-939, SCP-682 (hostile) and SCP-999 (Safe). SCPs ignore clearance and move toward the nearest active agent.

<b>TIPS</b>
- Travel in pairs: SCP-173 cannot touch a pair.
- Never end a round in SCP-096's cell. Walk in and contain it in the same turn.
- SCP-682 must be Stunned and Contained within the same window. Bring the MTF.
- Keycards: Admin Offices or the Research Lab (L3), then Security Command (L4), then Server Room (L5).

Based on the SCP Foundation (scp-wiki.wikidot.com), CC BY-SA 3.0. Original SCP articles belong to their respective authors. This game is released under CC BY-SA 3.0.]]

----------------------------------------------------------------------
-- STATE
----------------------------------------------------------------------
S = nil
OPTS = {}

function freshState()
    return {
        version = VERSION, phase = "building", built = false, diff = "normal",
        sel = {}, board = {tiles = {}, names = {}, infos = {}, title = ""},
        tileTop = 1.2, rooms = {}, agents = {}, scps = {},
        round = 1, maxRounds = 12, si = 12, siMax = 12, alert = 1, score = 0, target = 5,
        cur = 1, actions = 0, lockUntil = 0, lockUsed = 0, blackout = 0, decon = 0,
        agentSeal = 0, orderBonus = 0, warhead = 0, deck = {}, log = {},
        anomList = {}, anomIdx = 0, notebook = false, panelsHidden = false, useArt = USE_ART_DEFAULT,
        result = "",
    }
end

function onSave()
    if S == nil then return "" end
    return JSON.encode(S)
end

function onLoad(saved)
    math.randomseed(os.time())
    local ok = false
    if saved and saved ~= "" then
        local okDecode, data = pcall(JSON.decode, saved)
        if okDecode and type(data) == "table" and data.version == VERSION then S = data; ok = true end
    end
    if not ok then S = freshState() end
    for _, r in ipairs(ROOMS) do
        if S.rooms[r.id] == nil then S.rooms[r.id] = {searches = r.search or 0} end
    end
    for _, d in ipairs(SCPS) do
        if S.scps[d.id] == nil then
            S.scps[d.id] = {state = "contained", room = d.chamber, dmg = 0, stun = false, stunRound = 0, rage = false, target = 0, guid = ""}
        end
    end
    pcall(function()
        Lighting.light_intensity = 0.75
        Lighting.setLightColor({r = 1, g = 0.86, b = 0.80})
        Lighting.ambient_intensity = 0.9
        Lighting.apply()
    end)

    if not S.built or not boardIntact() then
        Wait.frames(buildBoard, 10)
    else
        if S.phase == "anomaly" then
            Wait.time(function() continueAnomaly() end, 1.5)
        elseif S.phase == "endround" then
            Wait.time(function() startRound() end, 1.5)
        end
    end
    Wait.frames(function()
        UI.setValue("rulesText", RULES_TEXT)
        UI.setValue("dossierText", dossierText())
        refreshAll()
    end, 20)
end

----------------------------------------------------------------------
-- HELPERS
----------------------------------------------------------------------
function fmt(...) return string.format(...) end

function shuffle(t)
    for i = #t, 2, -1 do
        local j = math.random(1, i)
        t[i], t[j] = t[j], t[i]
    end
    return t
end

function d6() return math.random(1, 6) end

function roomPos(rid)
    local r = ROOM_BY_ID[rid]
    return {x = (r.c - 2) * SPACING, z = (1.5 - r.r) * SPACING}
end

function addLog(msg, tint)
    table.insert(S.log, msg)
    while #S.log > 40 do table.remove(S.log, 1) end
    printToAll(msg, tint or {1, 1, 1})
end

function agentName(a) return ROLE_DEF[a.role].name end

function isActive(a) return a and not a.downed and not a.kia and not a.evac end

function activeAgentsIn(rid)
    local list = {}
    for i, a in ipairs(S.agents) do
        if a.room == rid and isActive(a) then table.insert(list, i) end
    end
    return list
end

function countAgents()
    local active, evac = 0, 0
    for _, a in ipairs(S.agents) do
        if isActive(a) then active = active + 1 end
        if a.evac then evac = evac + 1 end
    end
    return active, evac
end

function breachedIn(rid)
    local list = {}
    for _, id in ipairs(SCP_ORDER) do
        local s = S.scps[id]
        if s.state == "breached" and s.room == rid then table.insert(list, id) end
    end
    return list
end

function isSealed() return S.lockUntil >= S.round end

function obj(guid)
    if guid == nil or guid == "" then return nil end
    return getObjectFromGUID(guid)
end

function normalize(o, axis, target)
    local ok, b = pcall(function() return o.getBoundsNormalized() end)
    if not ok or not b or not b.size then return end
    local size = b.size[axis]
    if size and size > 0.01 then
        local sc = o.getScale()
        local f = target / size
        o.setScale({sc.x * f, sc.y * f, sc.z * f})
    end
end

----------------------------------------------------------------------
-- BOARD CONSTRUCTION
----------------------------------------------------------------------
function boardIntact()
    if not S.board or not S.board.tiles then return false end
    for _, r in ipairs(ROOMS) do
        if obj(S.board.tiles[r.id]) == nil then return false end
        if not S.useArt and obj(S.board.names[r.id]) == nil then return false end
        if obj(S.board.infos[r.id]) == nil then return false end
        if S.board.plates == nil or obj(S.board.plates[r.id]) == nil then return false end
    end
    for _, d in ipairs(SCPS) do
        if obj(S.scps[d.id].guid) == nil then return false end
    end
    return true
end

function destroyTracked()
    local function kill(g) local o = obj(g); if o then o.destruct() end end
    if S.board then
        for _, g in pairs(S.board.tiles or {}) do kill(g) end
        for _, g in pairs(S.board.names or {}) do kill(g) end
        for _, g in pairs(S.board.infos or {}) do kill(g) end
        for _, g in pairs(S.board.plates or {}) do kill(g) end
        for _, d in ipairs(S.board.doors or {}) do kill(d.g) end
        for _, g in ipairs(S.board.deco or {}) do kill(g) end
        kill(S.board.title)
    end
    for _, s in pairs(S.scps) do kill(s.guid); s.guid = "" end
    for _, a in ipairs(S.agents) do kill(a.guid) end
end

function buildBoard()
    destroyTracked()
    S.built = false
    S.phase = "building"
    S.agents = {}
    S.board = {tiles = {}, names = {}, infos = {}, title = "", plates = {}, doors = {}, deco = {}}
    TINT_CACHE = {}
    refreshAll()
    local tiles = {}
    for _, r in ipairs(ROOMS) do
        local p = roomPos(r.id)
        local tint = ZONE_BORDER[r.zone]
        if r.checkpoint then tint = {r = 0.62, g = 0.50, b = 0.14} end
        if r.gate then tint = {r = 0.18, g = 0.52, b = 0.28} end
        if r.silo then tint = {r = 0.70, g = 0.52, b = 0.08} end
        local room = r
        local o = spawnObject({
            type = "BlockSquare", position = {p.x, 2.2, p.z}, rotation = {0, 0, 0},
            sound = false,
            callback_function = function(t)
                local b = t.getBoundsNormalized()
                local sc = t.getScale()
                if b and b.size and b.size.x > 0.01 then
                    t.setScale({sc.x * TILE / b.size.x, sc.y * 0.25 / b.size.y, sc.z * TILE / b.size.z})
                end
                t.setColorTint(tint)
                t.setName(room.name .. "  [L" .. room.clr .. "]")
                t.setDescription(roomDescription(room))
            end,
        })
        S.board.tiles[r.id] = o.getGUID()
        table.insert(tiles, o)
    end
    Wait.condition(function() finishBuild() end, function()
        for _, t in ipairs(tiles) do
            if t == nil or (t.resting ~= nil and not t.resting) then return false end
        end
        return true
    end, 8, function() finishBuild() end)
end

function roomDescription(r)
    local parts = {"Clearance L" .. r.clr .. " required to enter."}
    if r.search then table.insert(parts, "Searchable.") end
    if r.research then table.insert(parts, "Research possible here.") end
    if r.checkpoint then table.insert(parts, "Checkpoint: can be sealed by Lockdown.") end
    if r.command then table.insert(parts, "Lockdown can be triggered here.") end
    if r.gate then table.insert(parts, "Exit: Evacuate here once the warhead is armed.") end
    if r.silo then table.insert(parts, "Arm the Alpha Warhead here (2 actions).") end
    if r.chamber then table.insert(parts, "Containment chamber of " .. SCP_DEF[r.chamber].name .. ".") end
    local adj = {}
    for _, n in ipairs(ADJ[r.id]) do table.insert(adj, ROOM_BY_ID[n].name) end
    table.insert(parts, "Connects to: " .. table.concat(adj, ", "))
    return table.concat(parts, "\n")
end

----------------------------------------------------------------------
-- BOARD DECOR (walls, doorways, floor plates, badges, props)
----------------------------------------------------------------------
CLR_COLOR = {
    {r = 0.70, g = 0.70, b = 0.72},   -- L1 grey
    {r = 0.30, g = 0.78, b = 0.35},   -- L2 green
    {r = 0.95, g = 0.80, b = 0.20},   -- L3 yellow
    {r = 1.00, g = 0.50, b = 0.10},   -- L4 orange
    {r = 0.90, g = 0.15, b = 0.15},   -- L5 red
}
CLR_HEX = {"#B3B3B8", "#4CC75A", "#F2CC33", "#FF8019", "#E62626"}
ZONE_BORDER = {
    EZ  = {r = 0.22, g = 0.38, b = 0.60},
    LCZ = {r = 0.55, g = 0.50, b = 0.28},
    HCZ = {r = 0.60, g = 0.16, b = 0.13},
}
WALL_TINT = {r = 0.10, g = 0.11, b = 0.13}
EXIT_TINT = {r = 0.20, g = 0.85, b = 0.35}
PROPS = {
    admin  = {"Tileset_Table", "Tileset_Chair"},
    seccom = {"Tileset_Table"},
    lab    = {"Tileset_Table", "Tileset_Chest"},
    armory = {"Tileset_Barrel", "Tileset_Barrel"},
    medbay = {"Tileset_Chest"},
    classd = {"Tileset_Chair"},
    silo   = {"Tileset_Barrel"},
    server = {"Tileset_Chest"},
}
TINT_CACHE = {}

function plateBase(r)
    if r.checkpoint then return {r = 0.20, g = 0.18, b = 0.10} end
    if r.gate then return {r = 0.10, g = 0.19, b = 0.13} end
    if r.silo then return {r = 0.22, g = 0.17, b = 0.05} end
    local z = ({EZ = {0.13, 0.15, 0.19}, LCZ = {0.16, 0.155, 0.14}, HCZ = {0.15, 0.10, 0.10}})[r.zone]
    local f = r.chamber and 0.65 or 1
    return {r = z[1] * f, g = z[2] * f, b = z[3] * f}
end

function artURL(path) return ART_BASE .. path end

function resizeTwice(o, fn)
    pcall(fn, o)
    Wait.time(function() if o ~= nil then pcall(fn, o) end end, 3)
    Wait.time(function() if o ~= nil then pcall(fn, o) end end, 8)
end

function fitTo(o, sx, sy, sz)
    local ok, b = pcall(function() return o.getBoundsNormalized() end)
    if not ok or not b or not b.size or b.size.x < 0.001 then return end
    local sc = o.getScale()
    o.setScale({sc.x * sx / b.size.x, sc.y * sy / b.size.y, sc.z * sz / b.size.z})
end

function spawnArtTile(r, pos, size)
    local url = artURL("rooms/" .. r.id .. ".jpg")
    local data = {
        Name = "Custom_Tile",
        Transform = {posX = pos[1], posY = pos[2], posZ = pos[3], rotX = 0, rotY = ART_TILE_ROT_Y, rotZ = 0, scaleX = 1, scaleY = 1, scaleZ = 1},
        ColorDiffuse = {r = 1, g = 1, b = 1}, Locked = true, Grid = false, Snap = false, Tooltip = true,
        Nickname = r.name .. "  [L" .. r.clr .. "]", Description = roomDescription(r),
        CustomImage = {ImageURL = url, ImageSecondaryURL = url, ImageScalar = 1.0, WidthScale = 0.0,
                       CustomTile = {Type = 0, Thickness = 0.1, Stackable = false, Stretch = false}},
    }
    local o = spawnObjectData({data = data, callback_function = function(t)
        resizeTwice(t, function(q)
            fitTo(q, size[1], size[2], size[3])
            q.setPosition({pos[1], pos[2], pos[3]})
            q.setLock(true)
        end)
    end})
    return o.getGUID()
end

function standeeData(img, name, desc, pos)
    local url = artURL("figs/" .. img .. ".png")
    return {
        Name = "Figurine_Custom",
        Transform = {posX = pos[1], posY = pos[2], posZ = pos[3], rotX = 0, rotY = 180, rotZ = 0, scaleX = 1, scaleY = 1, scaleZ = 1},
        ColorDiffuse = {r = 1, g = 1, b = 1}, Locked = false, Tooltip = true,
        Nickname = name, Description = desc,
        CustomImage = {ImageURL = url, ImageSecondaryURL = url, ImageScalar = 1.0, WidthScale = 0.0},
    }
end

function spawnBox(pos, size, tint, opts)
    opts = opts or {}
    local u = S.unit or {x = 1, y = 1, z = 1}
    local data = {
        Name = "BlockSquare",
        Transform = {posX = pos[1], posY = pos[2], posZ = pos[3], rotX = 0, rotY = 0, rotZ = 0,
                     scaleX = size[1] / u.x, scaleY = size[2] / u.y, scaleZ = size[3] / u.z},
        ColorDiffuse = tint, Locked = true,
        Nickname = opts.name or "", Description = opts.desc or "",
        Tooltip = opts.name ~= nil, Grid = false, Snap = false,
    }
    local o = spawnObjectData({data = data})
    if opts.noInteract then o.interactable = false end
    return o.getGUID()
end

function normalizeMax(o, target)
    local ok, b = pcall(function() return o.getBoundsNormalized() end)
    if not ok or not b or not b.size then return end
    local m = math.max(b.size.x, b.size.y, b.size.z)
    if m > 0.01 then
        local sc = o.getScale()
        local f = target / m
        o.setScale({sc.x * f, sc.y * f, sc.z * f})
    end
end

function buildDecor(top)
    local base = top - 0.25            -- table surface (tiles are 0.25 thick)
    S.board.plates, S.board.doors, S.board.deco = {}, {}, {}

    -- floor plates (darker inset) + clearance badges
    for _, r in ipairs(ROOMS) do
        local p = roomPos(r.id)
        if S.useArt then
            S.board.plates[r.id] = spawnArtTile(r, {p.x, top + 0.02, p.z}, {TILE - 0.2, 0.04, TILE - 0.2})
        else
            S.board.plates[r.id] = spawnBox({p.x, top + 0.01, p.z}, {TILE - 0.36, 0.02, TILE - 0.36}, plateBase(r),
                {name = r.name .. "  [L" .. r.clr .. "]", desc = roomDescription(r)})
            table.insert(S.board.deco, spawnBox({p.x - TILE / 2 + 0.42, top + 0.035, p.z - 1.6}, {0.42, 0.05, 0.42}, CLR_COLOR[r.clr], {noInteract = true}))
        end
    end

    -- walls and doorways
    local wallH, thick, door = 0.75, 0.22, 1.5
    local wy = base + wallH / 2
    local grid = {}
    for _, r in ipairs(ROOMS) do grid[r.c .. "," .. r.r] = r.id end
    local function connected(a, b)
        for _, n in ipairs(ADJ[a]) do if n == b then return true end end
        return false
    end
    local function wall(cx, cz, len, alongX)
        local size = alongX and {len, wallH, thick} or {thick, wallH, len}
        table.insert(S.board.deco, spawnBox({cx, wy, cz}, size, WALL_TINT, {noInteract = true}))
    end
    local function doorway(cx, cz, alongX, a, b)
        local seg = (SPACING - door) / 2 + thick / 2
        local off = door / 2 + seg / 2
        if alongX then wall(cx - off, cz, seg, true); wall(cx + off, cz, seg, true)
        else wall(cx, cz - off, seg, false); wall(cx, cz + off, seg, false) end
        local depth = SPACING - TILE + 0.12
        local size = alongX and {door, 0.27, depth} or {depth, 0.27, door}
        local lvl, name, tint
        if b then
            lvl = math.max(ROOM_BY_ID[a].clr, ROOM_BY_ID[b].clr)
            name = "Door: " .. ROOM_BY_ID[a].name .. " / " .. ROOM_BY_ID[b].name
            tint = CLR_COLOR[lvl]
        else
            lvl = 1
            name = "Surface exit: " .. ROOM_BY_ID[a].name
            tint = EXIT_TINT
        end
        local desc = b and ("Doors are colour-coded by keycard level. This one needs Level-" .. lvl .. ".") or "Leads to the surface. Evacuate here once the Alpha Warhead is armed."
        local g = spawnBox({cx, base + 0.135, cz}, size, tint, {name = name, desc = desc})
        table.insert(S.board.doors, {g = g, a = a, b = b or "", lvl = lvl, exit = (b == nil)})
    end

    for c = 0, 4 do
        for r = 0, 3 do
            local id = grid[c .. "," .. r]
            local p = roomPos(id)
            if c < 4 then
                local nb = grid[(c + 1) .. "," .. r]
                if connected(id, nb) then doorway(p.x + SPACING / 2, p.z, false, id, nb)
                else wall(p.x + SPACING / 2, p.z, SPACING + thick, false) end
            end
            if r < 3 then
                local nb = grid[c .. "," .. (r + 1)]
                if connected(id, nb) then doorway(p.x, p.z - SPACING / 2, true, id, nb)
                else wall(p.x, p.z - SPACING / 2, SPACING + thick, true) end
            end
            if r == 0 then
                if ROOM_BY_ID[id].gate then doorway(p.x, p.z + SPACING / 2, true, id, nil)
                else wall(p.x, p.z + SPACING / 2, SPACING + thick, true) end
            end
        end
    end
    wall(0, -2 * SPACING, 5 * SPACING + thick, true)
    wall(-2.5 * SPACING, 0, 4 * SPACING + thick, false)
    wall(2.5 * SPACING, 0, 4 * SPACING + thick, false)

    -- props (built-in RPG tileset furniture)
    local props = {}
    for rid, list in pairs(S.useArt and {} or PROPS) do
        local p = roomPos(rid)
        for k, name in ipairs(list) do
            local ok, o = pcall(spawnObject, {type = name, position = {p.x + TILE / 2 - 0.5 - (k - 1) * 0.75, top + 0.6, p.z + 1.6}, rotation = {0, 180, 0}, sound = false,
                callback_function = function(o) normalizeMax(o, 0.55); o.setName(ROOM_BY_ID[rid].name); o.setDescription(roomDescription(ROOM_BY_ID[rid])) end})
            if ok and o then
                table.insert(S.board.deco, o.getGUID())
                table.insert(props, o)
            end
        end
    end
    Wait.time(function()
        for _, o in ipairs(props) do pcall(function() o.setLock(true) end) end
    end, 3)
end

function tintCached(o, g, t)
    local key = string.format("%.2f,%.2f,%.2f", t.r, t.g, t.b)
    if TINT_CACHE[g] == key then return end
    TINT_CACHE[g] = key
    o.setColorTint(t)
end

function refreshBoardVisuals()
    if not S.built or not S.board or not S.board.plates then return end
    local inGame = S.phase ~= "setup" and S.phase ~= "building"
    for _, r in ipairs(ROOMS) do
        local g = S.board.plates[r.id]
        local o = obj(g)
        if o then
            local t = S.useArt and {r = 1, g = 1, b = 1} or plateBase(r)
            if inGame and S.useArt then
                local hostile = false
                for _, sid in ipairs(breachedIn(r.id)) do if sid ~= "999" then hostile = true end end
                if hostile then t = {r = 1, g = 0.5, b = 0.5}
                elseif r.checkpoint and isSealed() then t = {r = 1, g = 0.82, b = 0.45}
                elseif r.silo and S.warhead > 0 then t = {r = 1, g = 0.45, b = 0.4} end
            elseif inGame then
                local hostile = false
                for _, sid in ipairs(breachedIn(r.id)) do if sid ~= "999" then hostile = true end end
                if hostile then t = {r = 0.36, g = 0.05, b = 0.05}
                elseif r.checkpoint and isSealed() then t = {r = 0.42, g = 0.30, b = 0.02}
                elseif r.silo and S.warhead > 0 then t = {r = 0.50, g = 0.06, b = 0.02} end
            end
            tintCached(o, g, t)
        end
    end
    for _, d in ipairs(S.board.doors or {}) do
        local o = obj(d.g)
        if o then
            local t = d.exit and EXIT_TINT or CLR_COLOR[d.lvl]
            local cp = (ROOM_BY_ID[d.a] and ROOM_BY_ID[d.a].checkpoint) or (ROOM_BY_ID[d.b] and ROOM_BY_ID[d.b].checkpoint)
            if inGame and cp and isSealed() then t = {r = 0.55, g = 0.04, b = 0.04}
            elseif inGame and cp and S.agentSeal == S.round then t = {r = 0.50, g = 0.10, b = 0.60} end
            if d.exit and inGame and S.warhead > 0 then t = {r = 0.30, g = 1.00, b = 0.45} end
            tintCached(o, d.g, t)
        end
    end
end

function refreshHighlights()
    if not S.built then return end
    for i, a in ipairs(S.agents) do
        local o = obj(a.guid)
        if o then
            local desc = agentTooltip(a)
            if TINT_CACHE["desc" .. a.guid] ~= desc then
                TINT_CACHE["desc" .. a.guid] = desc
                o.setDescription(desc)
            end
            if S.phase == "agents" and i == S.cur and isActive(a) then o.highlightOn({r = 1, g = 0.95, b = 0.3})
            else o.highlightOff() end
        end
    end
    for _, id in ipairs(SCP_ORDER) do
        local s = S.scps[id]
        local o = obj(s.guid)
        if o then
            if s.state ~= "breached" or S.phase == "setup" then o.highlightOff()
            elseif s.stun then o.highlightOn({r = 0.4, g = 0.55, b = 1})
            elseif id == "999" then o.highlightOn({r = 1, g = 0.6, b = 0.1})
            elseif id == "096" and not s.rage then o.highlightOn({r = 0.9, g = 0.9, b = 0.9})
            else o.highlightOn({r = 1, g = 0.12, b = 0.12}) end
        end
    end
end

function finishBuild()
    if S.built then return end
    local top = 1.2
    for _, r in ipairs(ROOMS) do
        local t = obj(S.board.tiles[r.id])
        if t then
            t.setLock(true)
            local ok, b = pcall(function() return t.getBounds() end)
            if ok and b and b.center and b.size then top = b.center.y + b.size.y / 2 end
        end
    end
    S.tileTop = top
    S.unit = {x = 1, y = 1, z = 1}
    local t1 = obj(S.board.tiles[ROOMS[1].id])
    if t1 then
        local ok, b = pcall(function() return t1.getBoundsNormalized() end)
        local sc = t1.getScale()
        if ok and b and b.size and sc.x > 0 then
            S.unit = {x = b.size.x / sc.x, y = b.size.y / sc.y, z = b.size.z / sc.z}
        end
    end
    local okDecor, errDecor = pcall(buildDecor, top)
    if not okDecor then print("[SCP] decor: " .. tostring(errDecor)) end

    for _, r in ipairs(ROOMS) do
        local p = roomPos(r.id)
        local rid = r.id
        if not S.useArt then
            local nameObj = spawnObject({type = "3DText", position = {p.x, top + 0.05, p.z + 1.35}, rotation = {90, 0, 0}, sound = false,
                callback_function = function(o) o.setLock(true); o.interactable = false; o.TextTool.setFontSize(NAME_FONT); o.TextTool.setValue(r.label) end})
            S.board.names[r.id] = nameObj.getGUID()
        end
        local infoY = S.useArt and (top + 0.07) or (top + 0.05)
        local infoObj = spawnObject({type = "3DText", position = {p.x + 0.35, infoY, p.z - 1.6}, rotation = {90, 0, 0}, sound = false,
            callback_function = function(o) o.setLock(true); o.interactable = false; o.TextTool.setFontSize(INFO_FONT); o.TextTool.setValue(roomInfo(rid)) end})
        S.board.infos[r.id] = infoObj.getGUID()
    end
    local title = spawnObject({type = "3DText", position = {0, top + 0.05, 2 * SPACING + 2.4}, rotation = {90, 0, 0}, sound = false,
        callback_function = function(o)
            o.setLock(true); o.interactable = false; o.TextTool.setFontSize(52)
            o.TextTool.setValue("SITE-19  //  SECURE. CONTAIN. PROTECT.")
            o.TextTool.setFontColor({r = 0.85, g = 0.15, b = 0.15})
        end})
    S.board.title = title.getGUID()

    for _, d in ipairs(SCPS) do
        local s = S.scps[d.id]
        s.state = "contained"; s.room = d.chamber
        local okS, errS = pcall(spawnSCP, d.id)
        if not okS then print("[SCP] spawn " .. d.id .. ": " .. tostring(errS)) end
    end

    if not S.notebook then
        pcall(function()
            Notes.addNotebookTab({title = "SCP Rules", body = stripTags(RULES_TEXT), color = "Grey"})
            Notes.addNotebookTab({title = "SCP Dossiers", body = stripTags(dossierText()), color = "Grey"})
        end)
        S.notebook = true
    end

    S.built = true
    S.phase = "setup"
    Wait.time(function()
        for _, r in ipairs(ROOMS) do placeRoom(r.id) end
        refreshAll()
    end, 1)
    refreshAll()
    addLog("Site-19 is online. Choose a difficulty and your agents, then press START.", {0.8, 0.8, 0.8})
end

function spawnSCP(id)
    local d = SCP_DEF[id]
    local s = S.scps[id]
    local p = roomPos(s.room)
    if S.useArt then
        local o = spawnObjectData({data = standeeData("scp_" .. id, d.name .. " - " .. d.nick .. " (" .. d.class .. ")", stripTags(scpTooltip(id)), {p.x + 1, S.tileTop + 1, p.z}),
            callback_function = function(o) resizeTwice(o, function(q) normalize(q, "y", 1.7) end); tintSCP(id) end})
        s.guid = o.getGUID()
        return
    end
    local o = spawnObject({type = d.fig, position = {p.x + 1, S.tileTop + 1, p.z}, rotation = {0, 180, 0}, sound = false,
        callback_function = function(o)
            if d.width then normalize(o, "x", d.width) else normalize(o, "y", d.height or 1.6) end
            o.setName(d.name .. " - " .. d.nick .. " (" .. d.class .. ")")
            o.setDescription(stripTags(scpTooltip(id)))
            tintSCP(id)
        end})
    s.guid = o.getGUID()
end

function stripTags(t)
    -- removes <rich text> tags without Lua patterns (MoonSharp rejects
    -- patterns on long strings with "pattern too complex")
    local out, i, n = {}, 1, #t
    while i <= n do
        local lt = string.find(t, "<", i, true)
        if not lt then table.insert(out, string.sub(t, i)); break end
        local gt = string.find(t, ">", lt + 1, true)
        if not gt then table.insert(out, string.sub(t, i)); break end
        table.insert(out, string.sub(t, i, lt - 1))
        i = gt + 1
    end
    return table.concat(out)
end

function roomInfo(rid)
    local r = ROOM_BY_ID[rid]
    local parts = {}
    if not S.useArt then table.insert(parts, "L" .. r.clr) end
    local st = S.rooms[rid] or {searches = 0}
    if (st.searches or 0) > 0 then table.insert(parts, "Search " .. st.searches) end
    if r.research then table.insert(parts, "Research") end
    if r.checkpoint and isSealed() and S.phase ~= "setup" then table.insert(parts, "SEALED") end
    if r.checkpoint and S.agentSeal == S.round and S.phase ~= "setup" then table.insert(parts, "079 LOCK") end
    if r.gate then table.insert(parts, "EXIT") end
    if r.silo then table.insert(parts, S.warhead > 0 and ("ARMED: " .. S.warhead) or "WARHEAD") end
    if #parts == 0 then return " " end
    return table.concat(parts, "  |  ")
end

function refreshRoomLabels()
    if not S.built then return end
    for _, r in ipairs(ROOMS) do
        local o = obj(S.board.infos[r.id])
        if o and o.TextTool then
            pcall(function()
                o.TextTool.setValue(roomInfo(r.id))
                local red = (r.checkpoint and isSealed() and S.phase ~= "setup") or (r.silo and S.warhead > 0)
                o.TextTool.setFontColor(red and {r = 1, g = 0.3, b = 0.3} or {r = 0.85, g = 0.85, b = 0.85})
            end)
        end
    end
end

----------------------------------------------------------------------
-- PIECE PLACEMENT
----------------------------------------------------------------------
function placeRoom(rid)
    local p = roomPos(rid)
    local y = S.tileTop + 0.8
    local k = 0
    for _, a in ipairs(S.agents) do
        if a.room == rid and not a.kia and not a.evac then
            k = k + 1
            local col = (k - 1) % 2
            local row = math.floor((k - 1) / 2) % 3
            local o = obj(a.guid)
            if o then o.setPositionSmooth({p.x - 1.55 + col * 0.75, y, p.z + 0.65 - row * 0.7}, false, true) end
        end
    end
    k = 0
    for _, id in ipairs(SCP_ORDER) do
        local s = S.scps[id]
        if s.room == rid then
            k = k + 1
            local col = (k - 1) % 2
            local row = math.floor((k - 1) / 2) % 3
            local o = obj(s.guid)
            if o then o.setPositionSmooth({p.x + 0.55 + col * 0.95, y + 0.2 * math.floor((k - 1) / 6), p.z + 0.65 - row * 0.7}, false, true) end
        end
    end
end

function placeAll()
    for _, r in ipairs(ROOMS) do placeRoom(r.id) end
end

function tintSCP(id)
    local o = obj(S.scps[id].guid)
    if not o then return end
    local d = SCP_DEF[id]
    if S.useArt then
        if S.scps[id].state == "breached" then o.setColorTint({r = 1, g = 1, b = 1})
        else o.setColorTint({r = 0.32, g = 0.32, b = 0.36}) end
        return
    end
    if S.scps[id].state == "breached" then o.setColorTint(d.color)
    else o.setColorTint({r = 0.22, g = 0.22, b = 0.25}) end
end

function tintAgent(a)
    local o = obj(a.guid)
    if not o then return end
    local c = ROLE_DEF[a.role].color
    if S.useArt then c = {r = 1, g = 1, b = 1} end
    if a.downed then o.setColorTint({r = c.r * 0.3, g = c.g * 0.3, b = c.b * 0.3})
    else o.setColorTint(c) end
end

function spawnAgentPawn(a)
    local role = ROLE_DEF[a.role]
    local p = roomPos(a.room)
    if S.useArt then
        local o = spawnObjectData({data = standeeData("agent_" .. a.role, role.name .. ((a.owner ~= "" and (" (" .. a.owner .. ")")) or ""), stripTags(agentTooltip(a)), {p.x - 1, S.tileTop + 1, p.z}),
            callback_function = function(o) resizeTwice(o, function(q) normalize(q, "y", 1.5) end) end})
        a.guid = o.getGUID()
        return
    end
    local o = spawnObject({type = "PlayerPawn", position = {p.x - 1, S.tileTop + 1, p.z}, rotation = {0, 180, 0}, sound = false,
        callback_function = function(o)
            normalize(o, "y", 1.2)
            o.setColorTint(role.color)
            o.setName(role.name .. ((a.owner ~= "" and (" (" .. a.owner .. ")")) or ""))
            o.setDescription(stripTags(agentTooltip(a)))
        end})
    a.guid = o.getGUID()
end

function onObjectDrop(color, dropped)
    if S == nil or not S.built then return end
    local guid = dropped.getGUID()
    for i, a in ipairs(S.agents) do
        if a.guid == guid then
            handleAgentDrop(i, a, color, dropped)
            return
        end
    end
    for _, id in ipairs(SCP_ORDER) do
        local s = S.scps[id]
        if s.guid == guid then
            Wait.time(function() placeRoom(s.room) end, 0.3)
            return
        end
    end
end

function roomAt(x, z)
    for _, r in ipairs(ROOMS) do
        local p = roomPos(r.id)
        if math.abs(x - p.x) <= TILE / 2 + 0.2 and math.abs(z - p.z) <= TILE / 2 + 0.2 then return r.id end
    end
    return nil
end

function handleAgentDrop(i, a, color, o)
    local pos = o.getPosition()
    local target = roomAt(pos.x, pos.z)
    if S.phase == "agents" and i == S.cur and target and target ~= a.room then
        local ok, why = canMove(a, target)
        if ok then
            if controlOK(Player[color], true) then
                doMove(a, target)
                return
            end
        elseif why then
            broadcastToColor(why, color, {1, 0.5, 0.5})
        end
    end
    Wait.time(function() if a.evac then placeEvac(a) else placeRoom(a.room) end end, 0.3)
end

function placeEvac(a)
    local o = obj(a.guid)
    if not o then return end
    local idx = 0
    for _, b in ipairs(S.agents) do
        if b.evac and b.room == a.room then idx = idx + 1 end
        if b == a then break end
    end
    local p = roomPos(a.room)
    o.setPositionSmooth({p.x - 1.2 + (idx - 1) * 0.8, S.tileTop + 0.8, p.z + SPACING / 2 + 1.3}, false, true)
end

----------------------------------------------------------------------
-- SETUP
----------------------------------------------------------------------
function setDiff(player, value, id)
    if S.phase ~= "setup" then return end
    local key = string.sub(id, 6)          -- strip "diff_"
    if DIFFS[key] then S.diff = key end
    refreshAll()
end

function toggleRole(player, value, id)
    if S.phase ~= "setup" then return end
    local key = string.sub(id, 6)          -- strip "role_"
    if not ROLE_DEF[key] then return end
    local cur = S.sel[key]
    local who = (player and player.color) or "White"
    if cur == nil or cur == false then
        S.sel[key] = who
    elseif cur == who then
        S.sel[key] = nil
    else
        S.sel[key] = who
    end
    refreshAll()
end

function startGame(player)
    if S.phase ~= "setup" or not S.built then return end
    local picked = 0
    for _, r in ipairs(ROLES) do if S.sel[r.key] then picked = picked + 1 end end
    if picked == 0 then
        broadcastToAll("Select at least one agent first.", {1, 0.6, 0.6})
        return
    end
    local D = DIFFS[S.diff]
    S.si, S.siMax, S.target, S.maxRounds = D.si, D.si, D.target, D.rounds
    S.round, S.alert, S.score, S.cur, S.actions = 1, D.alert or 1, 0, 1, 0
    S.lockUntil, S.lockUsed, S.blackout, S.decon, S.agentSeal, S.orderBonus, S.warhead = 0, 0, 0, 0, 0, 0, 0
    S.result = ""
    S.log = {}
    for _, a in ipairs(S.agents) do local o = obj(a.guid); if o then o.destruct() end end
    S.agents = {}
    for _, r in ipairs(ROLES) do
        if S.sel[r.key] then
            local a = {role = r.key, owner = S.sel[r.key], hp = r.hp, maxhp = r.hp, intel = (r.intel or 0) + 1, clr = r.clr,
                       medkits = r.medkits or 0, weapons = 0, scp500 = 0, hood = false, room = "hall",
                       downed = false, kia = false, evac = false, guid = ""}
            table.insert(S.agents, a)
            spawnAgentPawn(a)
        end
    end
    for _, r in ipairs(ROOMS) do S.rooms[r.id] = {searches = r.search or 0} end
    for _, d in ipairs(SCPS) do
        local s = S.scps[d.id]
        s.state = "contained"; s.room = d.chamber; s.dmg = 0; s.stun = false; s.stunRound = 0; s.rage = false; s.target = 0
    end
    local pool = shuffle({"096", "106", "049", "939", "682"})
    breach("173", true)
    for i = 1, D.breaches - 1 do breach(pool[i], true) end
    buildDeck()
    for _, d in ipairs(SCPS) do tintSCP(d.id) end
    addLog("=== CONTAINMENT BREACH AT SITE-19 (" .. D.name .. ") ===", {1, 0.3, 0.3})
    addLog("Re-contain " .. S.target .. " anomalies before the site falls. Good luck.", {1, 0.8, 0.8})
    Wait.time(placeAll, 0.5)
    startRound()
end

function buildDeck()
    S.deck = {}
    for _, id in ipairs(EVENT_ORDER) do
        for i = 1, EVENTS[id].n do table.insert(S.deck, id) end
    end
    shuffle(S.deck)
end

function resetToSetup()
    for _, a in ipairs(S.agents) do local o = obj(a.guid); if o then o.destruct() end end
    S.agents = {}
    for _, d in ipairs(SCPS) do
        local s = S.scps[d.id]
        s.state = "contained"; s.room = d.chamber; s.dmg = 0; s.stun = false; s.rage = false; s.target = 0
        tintSCP(d.id)
    end
    for _, r in ipairs(ROOMS) do S.rooms[r.id] = {searches = r.search or 0} end
    S.warhead, S.lockUntil, S.agentSeal = 0, 0, 0
    S.phase = "setup"
    placeAll()
    refreshAll()
end

function newGame(player)
    if S.phase ~= "over" then return end
    resetToSetup()
end

function abortGame(player)
    if not player.host then
        broadcastToColor("Only the host can abort the game.", player.color, {1, 0.6, 0.6})
        return
    end
    if S.phase == "setup" or S.phase == "building" then return end
    addLog("The host aborted the game.", {0.8, 0.8, 0.8})
    resetToSetup()
end

function toggleArt(player)
    if player and not player.host then
        broadcastToColor("Only the host can switch the art pack.", player.color, {1, 0.6, 0.6})
        return
    end
    if S.phase ~= "setup" then return end
    S.useArt = not S.useArt
    broadcastToAll(S.useArt and "Art pack ON - rebuilding Site-19..." or "Art pack OFF - rebuilding with built-in pieces...", {0.8, 0.8, 0.8})
    buildBoard()
end

function rebuildBoard(player)
    if not player.host then return end
    if S.phase ~= "setup" and S.phase ~= "over" then
        broadcastToColor("Abort the game before rebuilding the board.", player.color, {1, 0.6, 0.6})
        return
    end
    buildBoard()
end

----------------------------------------------------------------------
-- ROUND FLOW
----------------------------------------------------------------------
function startRound()
    S.phase = "agents"
    addLog("=== ROUND " .. S.round .. " / " .. S.maxRounds .. " ===", {0.6, 0.85, 1})
    if S.blackout == S.round then addLog("Blackout: every agent has 1 fewer action this round.", {1, 0.8, 0.4}) end
    startAgentTurn(1)
end

function startAgentTurn(i)
    if S.phase == "over" then return end
    while i <= #S.agents do
        local a = S.agents[i]
        if isActive(a) then
            S.cur = i
            S.phase = "agents"
            S.actions = ROLE_DEF[a.role].actions - ((S.blackout == S.round) and 1 or 0) + ((#S.agents == 1) and 1 or 0)
            local own = (a.owner ~= "" and (" [" .. a.owner .. "]")) or ""
            addLog(">> " .. agentName(a) .. own .. " - " .. S.actions .. " actions.", {0.7, 1, 0.7})
            refreshAll()
            return
        end
        i = i + 1
    end
    runAnomalyPhase()
end

function spendAction(n)
    S.actions = S.actions - (n or 1)
    refreshRoomLabels()
    if checkEnd() then return end
    local a = S.agents[S.cur]
    if S.actions <= 0 or not isActive(a) then
        startAgentTurn(S.cur + 1)
    else
        refreshAll()
    end
end

function endTurn(player)
    if S.phase ~= "agents" then return end
    if not controlOK(player) then return end
    addLog(agentName(S.agents[S.cur]) .. " ends their turn.", {0.75, 0.75, 0.75})
    startAgentTurn(S.cur + 1)
end

function runAnomalyPhase()
    S.phase = "anomaly"
    addLog("=== ANOMALY PHASE ===", {1, 0.4, 0.4})
    S.anomList = {}
    for _, id in ipairs(SCP_ORDER) do
        if S.scps[id].state == "breached" then table.insert(S.anomList, id) end
    end
    S.anomIdx = 0
    refreshAll()
    Wait.time(function() continueAnomaly() end, ANOM_DELAY)
end

function continueAnomaly()
    if S.phase ~= "anomaly" then return end
    S.anomIdx = S.anomIdx + 1
    if S.anomIdx > #S.anomList then
        endRound()
        return
    end
    activateSCP(S.anomList[S.anomIdx])
    refreshAll()
    if checkEnd() then return end
    Wait.time(function() continueAnomaly() end, ANOM_DELAY)
end

function endRound()
    S.phase = "endround"
    -- decontamination
    if S.decon == S.round then
        addLog("LCZ DECONTAMINATION: gas floods Light Containment!", {0.7, 1, 0.3})
        for _, a in ipairs(S.agents) do
            if isActive(a) and ROOM_BY_ID[a.room].zone == "LCZ" then damageAgent(a, 2, "decontamination gas") end
        end
        for _, id in ipairs(SCP_ORDER) do
            local s = S.scps[id]
            if s.state == "breached" and ROOM_BY_ID[s.room].zone == "LCZ" then stunSCP(id, S.round + 1) end
        end
        if checkEnd() then return end
    end
    -- downed agents with no SCP nearby get back up
    for _, a in ipairs(S.agents) do
        if a.downed and not a.kia and not a.evac then
            local threat = false
            for _, sid in ipairs(breachedIn(a.room)) do if sid ~= "999" then threat = true end end
            if not threat then
                healAgent(a, 1)
                addLog(agentName(a) .. " staggers back to their feet (1 HP).", {0.6, 1, 0.8})
            end
        end
    end
    -- breach pressure
    local keter, euclid, extra = 0, 0, 0
    for _, id in ipairs(SCP_ORDER) do
        local s = S.scps[id]
        if s.state == "breached" then
            local cls = SCP_DEF[id].class
            if cls == "Keter" then keter = keter + 1 elseif cls == "Euclid" then euclid = euclid + 1 end
        end
    end
    local loss = keter + extra + math.floor(euclid / 2)
    if loss > 0 then
        S.si = S.si - loss
        addLog("Loose anomalies wreck the site: Site Integrity -" .. loss .. " (now " .. S.si .. ").", {1, 0.5, 0.3})
    end
    if checkEnd() then return end
    -- warhead
    if S.warhead > 0 then
        S.warhead = S.warhead - 1
        if S.warhead <= 0 then detonate(); return end
        addLog("ALPHA WARHEAD: detonation in " .. S.warhead .. " round(s). Get to Gate A or Gate B!", {1, 0.3, 0.3})
    end
    -- alert
    if S.round % 3 == 0 then raiseAlert(1, "The breach is escalating.") end
    -- events
    local n = (S.alert >= 4) and 2 or 1
    for k = 1, n do
        drawEvent()
        if checkEnd() then return end
    end
    S.round = S.round + 1
    if S.round > S.maxRounds then
        gameOver(false, "TIME IS UP.\nThe O5 Council has authorised remote detonation of the Alpha Warhead. Site-19 is lost.")
        return
    end
    refreshRoomLabels()
    startRound()
end

function raiseAlert(n, why)
    local old = S.alert
    S.alert = math.max(1, math.min(5, S.alert + n))
    if S.alert ~= old then
        addLog("ALERT LEVEL " .. S.alert .. (why and (" - " .. why) or ""), {1, 0.6, 0.2})
    end
end

function checkEnd()
    if S.phase == "over" then return true end
    if S.score >= S.target then
        gameOver(true, "CONTAINMENT RESTORED.\nYour team re-contained " .. S.score .. " anomalies. Site-19 holds.\nSecure. Contain. Protect.")
        return true
    end
    if S.si <= 0 then
        gameOver(false, "SITE INTEGRITY COLLAPSED.\nSite-19 has been overrun. The Foundation has lost the site.")
        return true
    end
    local active, evac = countAgents()
    if active == 0 then
        if S.warhead > 0 and evac > 0 then detonate(); return true end
        gameOver(false, "NO PERSONNEL REMAINING.\nEvery agent is down. Site-19 goes dark.")
        return true
    end
    return false
end

function detonate()
    local _, evac = countAgents()
    addLog("*** THE ALPHA WARHEAD DETONATES ***", {1, 0.2, 0.2})
    if evac > 0 then
        gameOver(true, "PYRRHIC VICTORY.\nThe Alpha Warhead has erased Site-19 and everything in it.\n" .. evac .. " agent(s) made it out. (SCP-682 is probably fine.)")
    else
        gameOver(false, "THE ALPHA WARHEAD DETONATES.\nNo one made it out of Site-19.")
    end
end

function gameOver(win, text)
    S.phase = "over"
    S.result = (win and "<color=#66FF88>" or "<color=#FF5555>") .. text .. "</color>"
    addLog(stripTags(text), win and {0.4, 1, 0.5} or {1, 0.3, 0.3})
    broadcastToAll(win and "VICTORY" or "DEFEAT", win and {0.4, 1, 0.5} or {1, 0.3, 0.3})
    refreshAll()
end

----------------------------------------------------------------------
-- DAMAGE / STATUS
----------------------------------------------------------------------
function damageAgent(a, n, src)
    if not isActive(a) or n <= 0 then return false end
    a.hp = a.hp - n
    if a.hp <= 0 then
        a.hp = 0
        a.downed = true
        S.si = S.si - 1
        addLog(agentName(a) .. " takes " .. n .. " from " .. src .. " and is DOWN! Site Integrity -1.", {1, 0.3, 0.3})
        tintAgent(a)
        return true
    end
    addLog(agentName(a) .. " takes " .. n .. " damage from " .. src .. " (" .. a.hp .. "/" .. a.maxhp .. " HP).", {1, 0.6, 0.6})
    return false
end

function killAgent(a, why)
    a.kia = true
    a.downed = true
    a.hp = 0
    addLog(agentName(a) .. " is KILLED IN ACTION - " .. why, {0.8, 0.2, 0.2})
    local o = obj(a.guid)
    if o then o.destruct() end
    a.guid = ""
end

function healAgent(a, n)
    if a.kia or a.evac then return end
    local was = a.downed
    a.downed = false
    a.hp = math.min(a.maxhp, a.hp + n)
    if was then tintAgent(a) end
end

function stunSCP(id, skipRound)
    local s = S.scps[id]
    s.stun = true
    s.stunRound = skipRound
    s.dmg = 0
end

function breach(id, silent)
    local s = S.scps[id]
    s.state = "breached"
    s.room = SCP_DEF[id].chamber
    s.dmg, s.stun, s.stunRound, s.rage, s.target = 0, false, 0, false, 0
    tintSCP(id)
    placeRoom(s.room)
    if not silent then
        addLog(SCP_DEF[id].name .. " (" .. SCP_DEF[id].nick .. ") HAS BREACHED CONTAINMENT!", {1, 0.25, 0.25})
    end
end

function breachRandom()
    local cands = {}
    for _, id in ipairs(HOSTILE) do
        if S.scps[id].state == "contained" then table.insert(cands, id) end
    end
    if #cands == 0 then
        raiseAlert(1, "Every chamber is holding, for now.")
        return
    end
    breach(cands[math.random(1, #cands)])
end

function containSCP(id)
    local s = S.scps[id]
    local old = s.room
    s.state = "contained"
    s.room = SCP_DEF[id].chamber
    s.dmg, s.stun, s.stunRound, s.rage, s.target = 0, false, 0, false, 0
    tintSCP(id)
    placeRoom(old)
    placeRoom(s.room)
end

----------------------------------------------------------------------
-- SCP BEHAVIOUR
----------------------------------------------------------------------
function bfs(from, passable)
    local dist, prev, q, h = {}, {}, {from}, 1
    dist[from] = 0
    while h <= #q do
        local u = q[h]; h = h + 1
        for _, v in ipairs(ADJ[u]) do
            if dist[v] == nil and passable(v) then
                dist[v] = dist[u] + 1
                prev[v] = u
                table.insert(q, v)
            end
        end
    end
    return dist, prev
end

function firstStep(from, to, prev)
    local cur = to
    local guard = 0
    while prev[cur] ~= nil and prev[cur] ~= from and guard < 50 do cur = prev[cur]; guard = guard + 1 end
    if prev[cur] == from then return cur end
    return nil
end

function scpPassable(id)
    return function(v)
        if id == "106" then return true end
        if id == "096" and S.scps[id].rage then return true end
        if id == "682" then return true end
        if isSealed() and ROOM_BY_ID[v].checkpoint then return false end
        return true
    end
end

function stepToward(id, targetRoomFn)
    local s = S.scps[id]
    local pass = scpPassable(id)
    local dist, prev = bfs(s.room, pass)
    local goal = targetRoomFn(dist)
    if goal == nil or goal == s.room then return false end
    local nxt = firstStep(s.room, goal, prev)
    if nxt == nil then return false end
    local old = s.room
    s.room = nxt
    placeRoom(old)
    placeRoom(nxt)
    return true
end

function nearestAgentRoom(dist)
    local best, bestD, ties = nil, 999, {}
    for _, a in ipairs(S.agents) do
        if isActive(a) and dist[a.room] ~= nil then
            local d = dist[a.room]
            if d < bestD then bestD = d; ties = {a.room}
            elseif d == bestD then table.insert(ties, a.room) end
        end
    end
    if #ties > 0 then best = ties[math.random(1, #ties)] end
    return best, bestD
end

function randomStep(id)
    local s = S.scps[id]
    local pass = scpPassable(id)
    local opts = {}
    for _, v in ipairs(ADJ[s.room]) do if pass(v) then table.insert(opts, v) end end
    if #opts == 0 then return end
    local old = s.room
    s.room = opts[math.random(1, #opts)]
    placeRoom(old)
    placeRoom(s.room)
end

function moveTowardAgents(id, steps)
    local s = S.scps[id]
    for i = 1, steps do
        if #activeAgentsIn(s.room) > 0 then return end
        local moved = stepToward(id, function(dist) local r = nearestAgentRoom(dist); return r end)
        if not moved then return end
    end
end

function activateSCP(id)
    local s = S.scps[id]
    local d = SCP_DEF[id]
    if s.state ~= "breached" then return end
    if s.stun then
        if s.stunRound >= S.round then
            addLog(d.name .. " is stunned and does nothing.", {0.7, 0.7, 1})
            return
        end
        s.stun = false
        s.stunRound = 0
        addLog(d.name .. " shakes off the stun.", {0.8, 0.8, 0.8})
    end
    local bonus = (S.alert >= 5) and 1 or 0
    local startRoom = s.room

    if id == "999" then
        randomStep(id)
        local here = activeAgentsIn(s.room)
        for _, i in ipairs(here) do
            local a = S.agents[i]
            if a.hp < a.maxhp then healAgent(a, 1); addLog("SCP-999 hugs " .. agentName(a) .. ". +1 HP. Everyone feels better.", {1, 0.7, 0.3}) end
        end
        if #here == 0 then addLog("SCP-999 bounces into the " .. ROOM_BY_ID[s.room].name .. ".", {1, 0.7, 0.3}) end
        return
    end

    if id == "096" then
        if not s.rage then
            local here = activeAgentsIn(s.room)
            if #here > 0 then
                s.rage = true
                s.target = here[math.random(1, #here)]
                addLog("SCP-096 SEES THE FACE OF " .. string.upper(agentName(S.agents[s.target])) .. ". IT SCREAMS.", {1, 0.2, 0.2})
            else
                addLog("SCP-096 sits in the " .. ROOM_BY_ID[s.room].name .. ", face covered, weeping.", {0.8, 0.8, 0.8})
                return
            end
        end
        local tgt = S.agents[s.target]
        if not isActive(tgt) then
            s.rage = false; s.target = 0
            addLog("SCP-096 has lost its target and calms down.", {0.8, 0.8, 0.8})
            return
        end
        for step = 1, d.move + bonus do
            if s.room == tgt.room then break end
            local moved = stepToward(id, function(dist) return tgt.room end)
            if not moved then break end
        end
        if s.room == tgt.room then
            damageAgent(tgt, d.dmg, "SCP-096")
            if not isActive(tgt) then
                s.rage = false; s.target = 0
                addLog("SCP-096 falls silent over its victim.", {0.8, 0.8, 0.8})
            end
        else
            addLog("SCP-096 charges toward " .. agentName(tgt) .. " (now in " .. ROOM_BY_ID[s.room].name .. ").", {1, 0.4, 0.4})
        end
        return
    end

    if id == "939" then
        local dist = bfs(s.room, scpPassable(id))
        local _, nd = nearestAgentRoom(dist)
        if nd == nil or nd > 3 then
            for k = 1, d.move + bonus do randomStep(id) end
            if #activeAgentsIn(s.room) == 0 then
                addLog("SCP-939 prowls into the " .. ROOM_BY_ID[s.room].name .. ", calling out in borrowed voices.", {0.9, 0.6, 0.6})
                return
            end
        else
            moveTowardAgents(id, d.move + bonus)
        end
    elseif id == "049" then
        -- 049 also hunts the Downed
        moveTowardAgents(id, d.move + bonus)
    else
        moveTowardAgents(id, d.move + bonus)
    end

    local here = activeAgentsIn(s.room)

    if id == "049" then
        for _, a in ipairs(S.agents) do
            if a.room == s.room and a.downed and not a.kia and not a.evac then
                killAgent(a, "SCP-049 has 'cured' them. Site Integrity -1.")
                S.si = S.si - 1
            end
        end
    end

    if #here == 0 then
        if s.room ~= startRoom then
            addLog(d.name .. " moves to the " .. ROOM_BY_ID[s.room].name .. ".", {0.9, 0.6, 0.6})
        else
            addLog(d.name .. " lurks in the " .. ROOM_BY_ID[s.room].name .. ".", {0.9, 0.6, 0.6})
        end
        return
    end

    if id == "173" then
        if #here == 1 then
            damageAgent(S.agents[here[1]], d.dmg, "SCP-173 (a snap in the dark)")
        else
            addLog("SCP-173 is in the " .. ROOM_BY_ID[s.room].name .. ", but " .. #here .. " agents keep their eyes on it. It cannot move.", {0.8, 0.8, 1})
        end
    elseif id == "106" then
        do
            local a = S.agents[here[math.random(1, #here)]]
            damageAgent(a, d.dmg, "SCP-106's corrosion")
            if isActive(a) then
                local opts = {}
                for _, r in ipairs(ROOMS) do if r.id ~= a.room then table.insert(opts, r.id) end end
                local old = a.room
                a.room = opts[math.random(1, #opts)]
                addLog(agentName(a) .. " is dragged through the pocket dimension and spat out in the " .. ROOM_BY_ID[a.room].name .. ".", {0.7, 0.5, 0.4})
                placeRoom(old); placeRoom(a.room)
            end
        end
    elseif id == "049" then
        local a = S.agents[here[math.random(1, #here)]]
        local down = damageAgent(a, d.dmg, "SCP-049's touch")
        if down then
            killAgent(a, "SCP-049 has 'cured' them. Site Integrity -1.")
            S.si = S.si - 1
        end
    elseif id == "939" then
        local a = S.agents[here[math.random(1, #here)]]
        damageAgent(a, d.dmg + ((#here == 1) and 1 or 0), "SCP-939")
    elseif id == "682" then
        addLog("SCP-682 tears through the " .. ROOM_BY_ID[s.room].name .. "!", {1, 0.3, 0.3})
        for _, i in ipairs(here) do damageAgent(S.agents[i], d.dmg, "SCP-682") end
    end
end

----------------------------------------------------------------------
-- EVENTS
----------------------------------------------------------------------
function drawEvent()
    if #S.deck == 0 then buildDeck() end
    local id = table.remove(S.deck, 1)
    local e = EVENTS[id]
    addLog("SITE EVENT: " .. e.title .. " - " .. e.text, {1, 0.85, 0.3})
    broadcastToAll("SITE EVENT: " .. e.title, {1, 0.85, 0.3})
    resolveEvent(id)
    refreshRoomLabels()
end

function resolveEvent(id)
    if id == "failure" then
        breachRandom()
    elseif id == "cascade" then
        breachRandom(); raiseAlert(1, "Cascade failure.")
    elseif id == "tesla" then
        for _, a in ipairs(S.agents) do if isActive(a) and a.room == "hczcp" then damageAgent(a, 1, "the tesla gate") end end
        for _, sid in ipairs(breachedIn("hczcp")) do stunSCP(sid, S.round + 1); addLog(SCP_DEF[sid].name .. " is caught in the discharge and stunned.", {0.7, 0.7, 1}) end
    elseif id == "blackout" then
        S.blackout = S.round + 1
    elseif id == "mtf" then
        local loose = {}
        for _, sid in ipairs(HOSTILE) do if S.scps[sid].state == "breached" then table.insert(loose, sid) end end
        if #loose > 0 then
            local sid = loose[math.random(1, #loose)]
            stunSCP(sid, S.round + 1)
            addLog("Nine-Tailed Fox pins down " .. SCP_DEF[sid].name .. ": it is stunned.", {0.7, 0.7, 1})
        end
        for _, a in ipairs(S.agents) do if isActive(a) then healAgent(a, 1) end end
    elseif id == "chaos" then
        local guarded = false
        for _, a in ipairs(S.agents) do
            if isActive(a) and (a.room == "seccom" or ROOM_BY_ID[a.room].gate) then guarded = true end
        end
        if guarded then addLog("Your agents repel the Insurgents at the surface.", {0.6, 1, 0.6})
        else S.si = S.si - 2; addLog("The Insurgents loot the site. Site Integrity -2.", {1, 0.4, 0.4}) end
    elseif id == "riot" then
        local guarded = false
        for _, a in ipairs(S.agents) do if isActive(a) and a.room == "classd" then guarded = true end end
        if guarded then addLog("Your agent restores order in the cells.", {0.6, 1, 0.6})
        else S.si = S.si - 1; addLog("The riot spreads. Site Integrity -1.", {1, 0.4, 0.4}) end
        S.rooms.classd.searches = S.rooms.classd.searches + 1
    elseif id == "supply" then
        for _, a in ipairs(S.agents) do if isActive(a) then a.intel = a.intel + 1 end end
    elseif id == "decon" then
        S.decon = S.round + 1
    elseif id == "o5" then
        S.si = math.min(S.siMax, S.si + 1)
        raiseAlert(-1)
    elseif id == "readings" then
        raiseAlert(1, "Anomalous readings.")
    elseif id == "scp079" then
        S.agentSeal = S.round + 1
    elseif id == "wander999" then
        local s = S.scps["999"]
        if s.state == "contained" then breach("999")
        else
            for _, i in ipairs(activeAgentsIn(s.room)) do healAgent(S.agents[i], 1) end
        end
    elseif id == "medsupply" then
        S.rooms.medbay.searches = S.rooms.medbay.searches + 2
    elseif id == "orders" then
        S.orderBonus = 2
    end
end

----------------------------------------------------------------------
-- AGENT ACTIONS
----------------------------------------------------------------------
function canMove(a, to)
    local isAdj = false
    for _, n in ipairs(ADJ[a.room]) do if n == to then isAdj = true end end
    if not isAdj then return false, "You can only move to a connected room." end
    local r = ROOM_BY_ID[to]
    local trapped = a.clr < ROOM_BY_ID[a.room].clr   -- doors always open from the inside
    if a.clr < r.clr and not trapped then return false, r.name .. " needs Level-" .. r.clr .. " clearance." end
    if r.checkpoint and S.agentSeal == S.round then return false, "SCP-079 has locked the checkpoint doors this round." end
    if S.actions < 1 then return false, "No actions left." end
    return true
end

function doMove(a, to)
    local from = a.room
    a.room = to
    addLog(agentName(a) .. " moves to the " .. ROOM_BY_ID[to].name .. ".", {0.8, 0.9, 1})
    placeRoom(from)
    placeRoom(to)
    spendAction(1)
end

function doSearch(a)
    local st = S.rooms[a.room]
    st.searches = st.searches - 1
    local tbl = LOOT[ROOM_BY_ID[a.room].loot] or {"nothing"}
    local item = tbl[math.random(1, #tbl)]
    local msg = applyLoot(a, item)
    addLog(agentName(a) .. " searches the " .. ROOM_BY_ID[a.room].name .. " and " .. msg .. ".", {0.8, 1, 0.8})
    spendAction(1)
end

function applyLoot(a, item)
    if string.sub(item, 1, 3) == "key" then
        local lv = tonumber(string.sub(item, 4))
        if a.clr < lv then a.clr = lv; return "finds a LEVEL-" .. lv .. " KEYCARD" end
        a.intel = a.intel + 1
        return "finds a Level-" .. lv .. " keycard they don't need, plus some files (+1 Intel)"
    elseif string.sub(item, 1, 5) == "intel" then
        local n = tonumber(string.sub(item, 6))
        a.intel = a.intel + n
        return "recovers research files (+" .. n .. " Intel)"
    elseif item == "medkit" then
        a.medkits = a.medkits + 1
        return "finds a MEDKIT"
    elseif item == "weapon" then
        if a.weapons < 2 then a.weapons = a.weapons + 1; return "finds a WEAPON (+1 Suppress die)" end
        a.intel = a.intel + 1
        return "finds spare ammunition and a field manual (+1 Intel)"
    elseif item == "armor" then
        a.maxhp = a.maxhp + 1; a.hp = a.hp + 1
        return "finds BODY ARMOUR (+1 max HP)"
    elseif item == "scp500" then
        a.scp500 = a.scp500 + 1
        return "finds a pill of SCP-500 (heals completely)"
    elseif item == "hood" then
        if a.hood then a.intel = a.intel + 1; return "finds another containment hood and some notes (+1 Intel)" end
        a.hood = true
        return "finds a CONTAINMENT HOOD (SCP-096 can be contained at 6+ even while enraged)"
    elseif item == "ambush" then
        damageAgent(a, 1, "escaped Class-D")
        return "is jumped by escaped Class-D personnel"
    end
    return "finds nothing useful"
end

function doResearch(a)
    local r = ROOM_BY_ID[a.room]
    local gain = 1 + ((a.role == "research") and 1 or 0)
    a.intel = a.intel + gain
    if r.research then
        addLog(agentName(a) .. " studies the data in the " .. r.name .. " (+" .. gain .. " Intel).", {0.7, 0.85, 1})
    else
        local seen = breachedIn(a.room)
        addLog(agentName(a) .. " observes " .. SCP_DEF[seen[1]].name .. " up close (+" .. gain .. " Intel).", {0.7, 0.85, 1})
        local s = S.scps["096"]
        if s.state == "breached" and s.room == a.room and not s.rage then
            s.rage = true
            s.target = S.cur
            addLog("...and catches a glimpse of SCP-096's face. IT SCREAMS.", {1, 0.2, 0.2})
        end
    end
    spendAction(1)
end

function suppressDice(a)
    return 1 + (ROLE_DEF[a.role].dice or 0) + math.min(2, a.weapons)
end

function doSuppress(a, id)
    local s = S.scps[id]
    local d = SCP_DEF[id]
    local n = suppressDice(a)
    local rolls, hits = {}, 0
    for i = 1, n do
        local v = d6()
        table.insert(rolls, v)
        if v >= 4 then hits = hits + 1 end
    end
    s.dmg = s.dmg + hits
    local msg = agentName(a) .. " fires on " .. d.name .. ": [" .. table.concat(rolls, " ") .. "] = " .. hits .. " hit(s)"
    if s.dmg >= d.res then
        stunSCP(id, S.round + 1)
        msg = msg .. ". " .. d.name .. " is STUNNED!"
    else
        msg = msg .. " (" .. s.dmg .. "/" .. d.res .. " to stun)."
    end
    addLog(msg, {1, 0.9, 0.6})
    if id == "096" and not s.rage then
        s.rage = true
        s.target = S.cur
        addLog("SCP-096 is ENRAGED and hunts " .. agentName(a) .. "!", {1, 0.2, 0.2})
    end
    spendAction(1)
end

function containCost(a, id)
    local c = SCP_DEF[id].cost
    if a.role == "contain" then c = c - 1 end
    return math.max(0, c)
end

function containTarget(a, id)
    local d = SCP_DEF[id]
    local s = S.scps[id]
    if id == "096" and s.rage and not a.hood then return d.diffRage end
    return d.diff
end

function containBonus(a, id)
    local s = S.scps[id]
    local b = 0
    if a.role == "contain" then b = b + 2 end
    if s.stun then b = b + 2 end
    local others = #activeAgentsIn(a.room) - 1
    b = b + math.min(2, math.max(0, others))
    b = b + S.orderBonus
    if S.alert >= 4 then b = b - 1 end
    return b
end

function containBlock(a, id)
    local s = S.scps[id]
    if id == "173" and #activeAgentsIn(a.room) < 2 then return "needs 2+ agents" end
    if id == "682" and not s.stun then return "stun it first" end
    if id == "106" and a.room ~= "c106" then return "only from its chamber" end
    if a.intel < containCost(a, id) then return "need " .. containCost(a, id) .. " Intel" end
    return nil
end

function doContain(a, id)
    local d = SCP_DEF[id]
    local cost = containCost(a, id)
    local tgt = containTarget(a, id)
    local bonus = containBonus(a, id)
    a.intel = a.intel - cost
    S.orderBonus = 0
    local r1, r2 = d6(), d6()
    local total = r1 + r2 + bonus
    local sign = (bonus >= 0) and "+" or ""
    local line = fmt("%s attempts to contain %s: [%d %d] %s%d = %d vs %d+", agentName(a), d.name, r1, r2, sign, bonus, total, tgt)
    if total >= tgt then
        addLog(line .. " - SUCCESS!", {0.4, 1, 0.5})
        containSCP(id)
        if id == "999" then
            S.si = math.min(S.siMax, S.si + 1)
            addLog("SCP-999 is gently escorted home. Site morale improves: Site Integrity +1.", {1, 0.7, 0.3})
        else
            S.score = S.score + 1
            addLog(d.name .. " is back in containment. Containment " .. S.score .. "/" .. S.target .. ".", {0.4, 1, 0.5})
            broadcastToAll(d.name .. " RE-CONTAINED (" .. S.score .. "/" .. S.target .. ")", {0.4, 1, 0.5})
        end
    else
        addLog(line .. " - FAILED. The Intel is wasted.", {1, 0.5, 0.4})
    end
    spendAction(1)
end

function doHeal(a, b, kind)
    if kind == "treat" then
        healAgent(b, 2)
        addLog(agentName(a) .. " treats " .. agentName(b) .. " (" .. b.hp .. "/" .. b.maxhp .. " HP).", {0.6, 1, 0.8})
    elseif kind == "medkit" then
        a.medkits = a.medkits - 1
        healAgent(b, 2)
        addLog(agentName(a) .. " uses a Medkit on " .. agentName(b) .. " (" .. b.hp .. "/" .. b.maxhp .. " HP).", {0.6, 1, 0.8})
    elseif kind == "scp500" then
        a.scp500 = a.scp500 - 1
        healAgent(b, b.maxhp)
        addLog(agentName(a) .. " gives SCP-500 to " .. agentName(b) .. ". Fully healed.", {0.6, 1, 0.8})
    elseif kind == "revive" then
        healAgent(b, 1)
        addLog(agentName(a) .. " drags " .. agentName(b) .. " back to their feet (1 HP).", {0.6, 1, 0.8})
    end
    spendAction(1)
end

function doLockdown(a)
    S.lockUntil = S.round + 1
    S.lockUsed = S.round
    addLog(agentName(a) .. " triggers LOCKDOWN: checkpoints are sealed to SCPs until the end of next round.", {1, 0.8, 0.3})
    broadcastToAll("LOCKDOWN: checkpoints sealed", {1, 0.8, 0.3})
    spendAction(1)
end

function doArm(a)
    S.warhead = 3
    addLog(agentName(a) .. " ARMS THE ALPHA WARHEAD. Detonation at the end of round " .. (S.round + 2) .. ". Evacuate via Gate A or Gate B!", {1, 0.2, 0.2})
    broadcastToAll("ALPHA WARHEAD ARMED", {1, 0.2, 0.2})
    spendAction(2)
end

function doEvac(a)
    a.evac = true
    addLog(agentName(a) .. " escapes Site-19 through " .. ROOM_BY_ID[a.room].name .. ".", {0.6, 1, 0.6})
    placeEvac(a)
    placeRoom(a.room)
    spendAction(1)
end

----------------------------------------------------------------------
-- CONTROL / UI ACTION DISPATCH
----------------------------------------------------------------------
function controlOK(player, quiet)
    local a = S.agents[S.cur]
    if not a then return false end
    if player == nil then return true end
    if a.owner == nil or a.owner == "" or player.color == a.owner or player.host then return true end
    local seated = false
    local ok, players = pcall(function() return Player.getPlayers() end)
    if ok and players then
        for _, p in ipairs(players) do if p.color == a.owner then seated = true end end
    end
    if not seated then return true end
    broadcastToColor("It's " .. agentName(a) .. "'s turn - controlled by " .. a.owner .. ".", player.color, {1, 0.6, 0.6})
    return false
end

function uiAction(player, value, id)
    if S.phase ~= "agents" then return end
    if not controlOK(player) then return end
    local opt = OPTS[id]
    if not opt then return end
    if opt.block then
        broadcastToColor(opt.block, player.color, {1, 0.6, 0.6})
        return
    end
    opt.run()
end

ACTION_IDS = {"mv1","mv2","mv3","mv4","search","research","sup1","sup2","sup3","con1","con2","con3","heal1","heal2","heal3","heal4","lockdown","warhead","evac"}

function buildOptions()
    OPTS = {}
    if S.phase ~= "agents" then return end
    local a = S.agents[S.cur]
    if not isActive(a) then return end
    local room = ROOM_BY_ID[a.room]

    -- moves
    for k, n in ipairs(ADJ[a.room]) do
        if k <= 4 then
            local to = n
            local ok, why = canMove(a, to)
            local r = ROOM_BY_ID[to]
            local label = "Move: " .. r.name .. "  (L" .. r.clr .. ")"
            local tip = wrap("MOVE (1 action)\nGo to the " .. r.name .. ". Needs Level-" .. r.clr .. " clearance; you have L" .. a.clr .. ".\n\n" .. roomDescription(r) .. ((not ok and why) and ("\n\nBLOCKED: " .. why) or ""))
            OPTS["mv" .. k] = {label = label, tip = tip, block = (not ok) and why or nil, run = function() doMove(a, to) end}
        end
    end
    -- search
    local st = S.rooms[a.room]
    if room.search and st.searches > 0 then
        OPTS.search = {label = "Search (" .. st.searches .. " left)", tip = wrap("SEARCH (1 action)\nDraw one random find from this room. " .. (LOOT_DESC[room.loot] or "") .. "\nSearches left here: " .. st.searches), run = function() doSearch(a) end}
    end
    -- research
    local here = breachedIn(a.room)
    if room.research or #here > 0 then
        local lbl = room.research and "Research (+Intel)" or ("Observe " .. SCP_DEF[here[1]].name .. " (+Intel)")
        local gain = 1 + ((a.role == "research") and 1 or 0)
        local tip = "RESEARCH (1 action)\nGain +" .. gain .. " Intel. Intel pays for Containment attempts."
        if not room.research then tip = tip .. "\nYou are observing a loose SCP up close." end
        local s96 = S.scps["096"]
        if s96.state == "breached" and s96.room == a.room and not s96.rage then tip = tip .. "\n\nWARNING: SCP-096 is here. Looking at it will ENRAGE it - and it will hunt you." end
        OPTS.research = {label = lbl, tip = wrap(tip), run = function() doResearch(a) end}
    end
    -- suppress
    local k = 0
    for _, sid in ipairs(here) do
        if sid ~= "999" and k < 3 then
            k = k + 1
            local d = SCP_DEF[sid]
            local id2 = sid
            local tip = fmt("SUPPRESS (1 action)\nRoll %d dice (1 base + role + weapons). Each 4+ is a hit. At %d hits %s is STUNNED: it skips its next activation and Containment gets +2. Current hits: %d.",
                suppressDice(a), d.res, d.name, S.scps[sid].dmg)
            if sid == "096" and not S.scps[sid].rage then tip = tip .. "\n\nWARNING: attacking SCP-096 ENRAGES it." end
            if sid == "682" then tip = tip .. "\n\nSCP-682 must be Stunned before it can be Contained." end
            OPTS["sup" .. k] = {label = fmt("Suppress %s (%d dice, %d/%d)", d.name, suppressDice(a), S.scps[sid].dmg, d.res), tip = wrap(tip), run = function() doSuppress(a, id2) end}
        end
    end
    -- contain
    local targets = {}
    for _, sid in ipairs(here) do if sid ~= "106" then table.insert(targets, sid) end end
    if a.room == "c106" and S.scps["106"].state == "breached" then table.insert(targets, 1, "106") end
    k = 0
    for _, sid in ipairs(targets) do
        if k < 3 then
            k = k + 1
            local d = SCP_DEF[sid]
            local id2 = sid
            local bonus = containBonus(a, sid)
            local need = containTarget(a, sid)
            local block = containBlock(a, sid)
            local name = (sid == "106") and "SCP-106 (Femur Breaker)" or d.name
            local lbl = fmt("Contain %s - %d Intel, 2d6%s%d vs %d+", name, containCost(a, sid), (bonus >= 0) and "+" or "", bonus, need)
            if block then lbl = lbl .. " [" .. block .. "]" end
            local tip = fmt("CONTAIN (1 action)\nPay %d Intel (you have %d), roll 2d6 %s%d and get %d+ to send %s back to its chamber.\nBonuses: Specialist +2, Stunned +2, +1 per other agent here (max 2), Director's Orders +2; Alert 4+ gives -1.\nThe Intel is spent even on a failure.",
                containCost(a, sid), a.intel, (bonus >= 0) and "+" or "", bonus, need, d.name)
            if block then tip = tip .. "\n\nBLOCKED: " .. block end
            OPTS["con" .. k] = {label = lbl, tip = wrap(tip), block = block and (d.name .. ": " .. block) or nil, run = function() doContain(a, id2) end}
        end
    end
    -- healing
    k = 0
    for _, b in ipairs(S.agents) do
        if k < 4 and b.room == a.room and not b.kia and not b.evac and (b.downed or b.hp < b.maxhp) then
            local tgt = b
            local who = (b == a) and "self" or agentName(b)
            local kind, lbl = nil, nil
            if a.role == "medic" then kind = "treat"; lbl = "Treat " .. who .. " (+2 HP)"
            elseif a.medkits > 0 then kind = "medkit"; lbl = "Medkit on " .. who .. " (+2 HP)"
            elseif a.scp500 > 0 then kind = "scp500"; lbl = "SCP-500 on " .. who .. " (full heal)"
            elseif b.downed and b ~= a then kind = "revive"; lbl = "Revive " .. who .. " (1 HP)" end
            if kind then
                k = k + 1
                local kk = kind
                local tips = {treat = "TREAT (1 action)\nMedical Officer ability: heal 2 HP without using items. Revives a Downed agent.",
                              medkit = "MEDKIT (1 action)\nUse one Medkit: heal 2 HP. Revives a Downed agent.",
                              scp500 = "SCP-500 (1 action)\nThe panacea. Heal to full HP, even from Downed.",
                              revive = "REVIVE (1 action)\nDrag a Downed ally back to their feet with 1 HP. No item needed."}
                OPTS["heal" .. k] = {label = lbl, tip = wrap(tips[kind]), run = function() doHeal(a, tgt, kk) end}
            end
        end
    end
    -- lockdown
    if (room.command or (a.role == "security" and room.checkpoint)) then
        local blk = (S.lockUsed == S.round) and "Lockdown was already used this round." or nil
        OPTS.lockdown = {label = "LOCKDOWN (seal checkpoints)", tip = wrap("LOCKDOWN (1 action, once per round)\nSeal both Checkpoints against SCPs until the end of next round. Enraged SCP-096, SCP-106 and SCP-682 ignore it. Agents can still pass."), block = blk, run = function() doLockdown(a) end}
    end
    -- warhead
    if room.silo and S.warhead == 0 then
        local blk = nil
        if a.clr < 5 then blk = "Arming the warhead needs Level-5 clearance." end
        if S.actions < 2 then blk = "Arming the warhead takes 2 actions." end
        OPTS.warhead = {label = "ARM ALPHA WARHEAD (2 actions)", tip = wrap("ARM ALPHA WARHEAD (2 actions, Level-5)\nThe last resort. The site is destroyed at the end of round " .. (S.round + 2) .. ". Any agent who Evacuates through Gate A or B first earns a Pyrrhic Victory; everyone left inside dies."), block = blk, run = function() doArm(a) end}
    end
    -- evacuate
    if room.gate and S.warhead > 0 then
        OPTS.evac = {label = "EVACUATE SITE-19", tip = wrap("EVACUATE (1 action)\nLeave Site-19 for good. This agent survives the warhead but can no longer act."), run = function() doEvac(a) end}
    end
end

----------------------------------------------------------------------
-- UI REFRESH
----------------------------------------------------------------------
function setActive(id, on) UI.setAttribute(id, "active", on and "true" or "false") end

-- Buttons ignore UI.setValue in TTS; their label is the "text" attribute.
function setButtonText(id, text) UI.setAttribute(id, "text", text) end

function refreshAll()
    if S == nil then return end
    local ok, err = pcall(function()
        buildOptions()
        refreshPanels()
        refreshStatus()
        refreshSetup()
        refreshAgents()
        refreshActions()
        refreshLog()
        refreshRoomLabels()
        refreshBoardVisuals()
        refreshHighlights()
    end)
    if not ok then print("[SCP UI] " .. tostring(err)) end
end

function refreshPanels()
    local inGame = (S.phase == "agents" or S.phase == "anomaly" or S.phase == "endround" or S.phase == "over")
    setActive("setupPanel", S.phase == "setup" or S.phase == "building")
    setActive("agentPanel", inGame and not S.panelsHidden)
    setActive("actionPanel", inGame and not S.panelsHidden)
    setActive("logPanel", not S.panelsHidden)
    setActive("overPanel", S.phase == "over")
    if S.phase == "over" then UI.setValue("overText", S.result) end
end

function refreshStatus()
    local t
    if S.phase == "setup" or S.phase == "building" then
        t = "<b>SCP: SITE-19 LOCKDOWN</b>   |   Awaiting personnel"
    else
        local phase = (S.phase == "agents") and "Agent Phase" or (S.phase == "anomaly" and "<color=#FF6060>Anomaly Phase</color>" or (S.phase == "over" and "Game Over" or "End of Round"))
        local siCol = (S.si <= 4) and "#FF5050" or ((S.si <= 7) and "#FFC040" or "#70FF90")
        t = fmt("Round <b>%d/%d</b>   |   Site Integrity <color=%s><b>%d/%d</b></color>   |   Alert <b>%d/5</b>   |   Contained <b>%d/%d</b>   |   %s",
            S.round, S.maxRounds, siCol, math.max(0, S.si), S.siMax, S.alert, S.score, S.target, phase)
        if isSealed() then t = t .. "   |   <color=#FFC040>LOCKDOWN</color>" end
        if S.warhead > 0 then t = t .. "   |   <color=#FF3030><b>WARHEAD: " .. S.warhead .. "</b></color>" end
    end
    UI.setValue("statusText", t)
end

function refreshSetup()
    if not (S.phase == "setup" or S.phase == "building") then return end
    for key, D in pairs(DIFFS) do
        local on = (S.diff == key)
        UI.setAttribute("diff_" .. key, "colors", on and "#7A1E1E|#962828|#5A1414|#333333" or "#2A3038|#3D4756|#1B1F24|#15171A")
        setButtonText("diff_" .. key, fmt("%s\nSI %d | Goal %d | %d breaches%s", D.name, D.si, D.target, D.breaches, (D.alert or 1) > 1 and " | Alert 2" or ""))
        UI.setAttribute("diff_" .. key, "tooltip", wrap(DIFF_TIP[key]))
    end
    local n = 0
    for _, r in ipairs(ROLES) do
        local own = S.sel[r.key]
        if own then n = n + 1 end
        UI.setAttribute("role_" .. r.key, "colors", own and "#1E5A2A|#287838|#144020|#333333" or "#2A3038|#3D4756|#1B1F24|#15171A")
        setButtonText("role_" .. r.key, fmt("%s\n%s\n%s", r.name, r.short, own and ("[" .. own .. "]") or "- click to join -"))
        local okT, tip = pcall(roleTooltip, r)
        UI.setAttribute("role_" .. r.key, "tooltip", okT and tip or r.desc)
    end
    local info
    if S.phase == "building" then info = "Building Site-19..."
    else info = fmt("%d agent(s) selected. Solo players: take 2-3 agents. Click an agent again to release it.", n) end
    UI.setValue("setupInfo", info)
    UI.setAttribute("startBtn", "interactable", (S.phase == "setup" and n > 0) and "true" or "false")
    setButtonText("artBtn", S.useArt and "Art pack: ON" or "Art pack: OFF")
    UI.setAttribute("artBtn", "tooltip", wrap("Painted floor tiles and standees, loaded from GitHub (" .. ART_BASE .. "). Every player needs internet access to GitHub. Turn OFF to use Tabletop Simulator's built-in pieces instead. Host only; rebuilds the board."))
end

----------------------------------------------------------------------
-- TOOLTIP TEXT
----------------------------------------------------------------------
-- Plain-string helpers. No Lua patterns: MoonSharp (TTS's Lua) throws
-- "pattern too complex" when patterns run over long strings.
function splitPlain(text, sep)
    local out, i = {}, 1
    while true do
        local j = string.find(text, sep, i, true)
        if not j then table.insert(out, string.sub(text, i)); break end
        table.insert(out, string.sub(text, i, j - 1))
        i = j + #sep
    end
    return out
end

function wrap(text, width)
    width = width or 52
    local out = {}
    for _, para in ipairs(splitPlain(text, "\n")) do
        local line = ""
        for _, word in ipairs(splitPlain(para, " ")) do
            if word ~= "" then
                if line == "" then line = word
                elseif #line + 1 + #word <= width then line = line .. " " .. word
                else table.insert(out, line); line = word end
            end
        end
        table.insert(out, line)
    end
    return table.concat(out, "\n")
end

function abilityText(r)
    local c = string.find(r.desc, ": ", 1, true)
    if c then return string.sub(r.desc, c + 2) end
    return r.desc
end

function roleTooltip(r)
    return wrap(fmt("%s\nHP %d  |  Clearance L%d  |  %d actions  |  %d Intel at start\n\n%s",
        string.upper(r.name), r.hp, r.clr, r.actions, (r.intel or 0) + 1, abilityText(r)))
end

function agentTooltip(a)
    local r = ROLE_DEF[a.role]
    local items = {}
    if a.medkits > 0 then table.insert(items, a.medkits .. " Medkit") end
    if a.weapons > 0 then table.insert(items, a.weapons .. " Weapon (+" .. a.weapons .. " die)") end
    if a.scp500 > 0 then table.insert(items, a.scp500 .. " SCP-500") end
    if a.hood then table.insert(items, "Containment Hood") end
    if #items == 0 then items = {"none"} end
    return wrap(fmt("%s\n%s\n\nSuppress dice: %d\nItems: %s\nControlled by: %s",
        string.upper(r.name), abilityText(r), suppressDice(a), table.concat(items, ", "), (a.owner ~= "" and a.owner) or "anyone"))
end

function scpTooltip(id)
    local d = SCP_DEF[id]
    local tn = (id == "096") and "6+ (9+ enraged)" or (d.diff .. "+")
    return wrap(fmt("%s - %s  [%s]\nMove %d | Damage %d | Resilience %d\nContain: %d Intel, %s\nChamber: %s\n\n%s",
        d.name, d.nick, d.class, d.move, d.dmg, d.res, d.cost, tn, ROOM_BY_ID[d.chamber].name, d.text))
end

LOOT_DESC = {
    office   = "Admin files: Level-3 keycards, Intel, maybe a Medkit.",
    security = "Security lockers: Level-4 keycards, weapons, Intel.",
    classd   = "Contraband: a Medkit, a weapon, Intel - or an ambush by escaped Class-D.",
    armory   = "Weapons (+1 Suppress die each, max 2) and body armour (+1 max HP).",
    medical  = "Medkits, and possibly a pill of SCP-500.",
    lab      = "Research Intel, a Level-3 keycard, or the SCP-096 Containment Hood.",
    server   = "Level-5 keycards (warhead access) and lots of Intel.",
}

DIFF_TIP = {
    easy   = "EASY\nMore Site Integrity, only 2 SCPs loose at the start, 4 containments to win, 14 rounds.",
    normal = "NORMAL\n3 SCPs loose at the start, 5 containments to win, 13 rounds.",
    keter  = "KETER\nStarts at Alert 2 (events and SCPs escalate sooner). 6 containments to win, 12 rounds.",
}

----------------------------------------------------------------------
-- PERSONNEL / ANOMALY CARDS
----------------------------------------------------------------------
function setTip(ids, tip)
    for _, id in ipairs(ids) do UI.setAttribute(id, "tooltip", tip) end
end

function refreshAgents()
    local n = #S.agents
    for i = 1, 6 do
        local id = "ag" .. i
        local a = S.agents[i]
        if a then
            setActive(id, true)
            local r = ROLE_DEF[a.role]
            local cur = (S.phase == "agents" and i == S.cur)
            UI.setAttribute(id, "color", cur and "#2A2812" or "#121820")
            UI.setAttribute(id .. "bar", "color", r.hex)
            local tag = ""
            if a.kia then tag = "  <color=#888888>KIA</color>"
            elseif a.evac then tag = "  <color=#70FF90>EVACUATED</color>"
            elseif a.downed then tag = "  <color=#FF5555>DOWNED</color>" end
            local own = (a.owner ~= "" and a.owner) or "anyone"
            UI.setValue(id .. "name", fmt("%s<color=%s><b>%s</b></color>  <size=11><color=#8A8A8A>%s</color></size>%s",
                cur and "<color=#FFFF66>></color> " or "", r.hex, r.name, own, tag))
            local frac = (a.maxhp > 0) and (a.hp / a.maxhp) or 0
            local w = math.floor(150 * frac)
            setActive(id .. "hp", w > 0)
            UI.setAttribute(id .. "hp", "width", tostring(math.max(1, w)))
            UI.setAttribute(id .. "hp", "color", (frac > 0.6) and "#4CC864" or ((frac > 0.3) and "#E8B030" or "#E04040"))
            local items = {}
            if a.medkits > 0 then table.insert(items, "Medkit x" .. a.medkits) end
            if a.weapons > 0 then table.insert(items, "Weapon x" .. a.weapons) end
            if a.scp500 > 0 then table.insert(items, "SCP-500") end
            if a.hood then table.insert(items, "Hood") end
            UI.setValue(id .. "hpt", fmt("%d/%d HP   %s", a.hp, a.maxhp, table.concat(items, "  ")))
            local where = (a.kia or a.evac) and "-" or ROOM_BY_ID[a.room].name
            UI.setValue(id .. "info", fmt("Intel <b>%d</b>   |   <color=%s>Clearance L%d</color>   |   %s", a.intel, CLR_HEX[a.clr] or "#FFFFFF", a.clr, where))
            setTip({id, id .. "name", id .. "info", id .. "hpt"}, agentTooltip(a))
        else
            setActive(id, false)
        end
    end
    local y = 34 + n * 66 + 6
    UI.setAttribute("scHeader", "offsetXY", "12 " .. tostring(-y))
    y = y + 26
    for k, sid in ipairs(SCP_ORDER) do
        local rid = "sc" .. k
        local s = S.scps[sid]
        local d = SCP_DEF[sid]
        UI.setAttribute(rid, "offsetXY", "8 " .. tostring(-y))
        y = y + 26
        local line, dot, bg
        if s.state == "breached" then
            local tags = ""
            if s.stun then tags = tags .. "  <color=#8899FF>STUNNED</color>" end
            if sid == "096" then
                if s.rage and S.agents[s.target] then tags = tags .. "  <color=#FF4040>ENRAGED > " .. agentName(S.agents[s.target]) .. "</color>"
                else tags = tags .. "  <color=#BBBBBB>dormant</color>" end
            end
            if s.dmg > 0 and not s.stun then tags = tags .. fmt("  <color=#E0C080>hits %d/%d</color>", s.dmg, d.res) end
            line = fmt("<b><color=#FF7070>%s</color></b> <size=10><color=#AAAAAA>%s</color></size>  @ %s%s", d.name, d.class, ROOM_BY_ID[s.room].name, tags)
            dot = (sid == "999") and "#FF9020" or (s.stun and "#6677FF" or "#FF2020")
            bg = (sid == "999") and "#1A140C" or "#2A0E10"
        else
            line = fmt("<color=#777777>%s  %s - contained</color>", d.name, d.nick)
            dot, bg = "#3A3A3A", "#101214"
        end
        UI.setValue(rid .. "t", line)
        UI.setAttribute(rid .. "dot", "color", dot)
        UI.setAttribute(rid, "color", bg)
        setTip({rid, rid .. "t"}, scpTooltip(sid))
    end
    UI.setAttribute("agentPanel", "height", tostring(y + 8))
end

function refreshActions()
    local a = S.agents[S.cur]
    if S.phase == "agents" and isActive(a) then
        local r = ROLE_DEF[a.role]
        local own = (a.owner ~= "" and a.owner) or "anyone"
        UI.setValue("curText", fmt("<color=%s><b>%s</b></color>  <size=12>(%s)</size>\nActions left: <b>%d</b>\n@ %s (L%d)",
            r.hex, r.name, own, S.actions, ROOM_BY_ID[a.room].name, ROOM_BY_ID[a.room].clr))
        setActive("endturn", true)
    elseif S.phase == "anomaly" then
        UI.setValue("curText", "<color=#FF6060><b>ANOMALY PHASE</b></color>\nThe SCPs are moving...")
        setActive("endturn", false)
    elseif S.phase == "over" then
        UI.setValue("curText", "<b>GAME OVER</b>")
        setActive("endturn", false)
    else
        UI.setValue("curText", "...")
        setActive("endturn", false)
    end
    for _, id in ipairs(ACTION_IDS) do
        local o = OPTS[id]
        if o then
            setActive(id, true)
            setButtonText(id, o.label)
            UI.setAttribute(id, "textColor", o.block and "#777777" or "#FFFFFF")
            UI.setAttribute(id, "tooltip", o.tip or "")
        else
            setActive(id, false)
        end
    end
end

function refreshLog()
    local lines = {}
    local start = math.max(1, #S.log - 8)
    for i = start, #S.log do table.insert(lines, S.log[i]) end
    UI.setValue("logText", table.concat(lines, "\n"))
end

function dossierText()
    local out = {"<b>THREAT DOSSIERS</b>  (Resilience = hits needed to Stun)\n"}
    for _, id in ipairs(SCP_ORDER) do
        local d = SCP_DEF[id]
        local tn = (id == "096") and "6+ / 9+ enraged" or (d.diff .. "+")
        table.insert(out, fmt("<b>%s - %s</b>  [%s]\nMove %d | Damage %d | Resilience %d | Contain: %d Intel, %s | Chamber: %s\n%s\n",
            d.name, d.nick, d.class, d.move, d.dmg, d.res, d.cost, tn, ROOM_BY_ID[d.chamber].name, d.text))
    end
    table.insert(out, "\n<b>PERSONNEL</b>\n")
    for _, r in ipairs(ROLES) do
        table.insert(out, fmt("<b>%s</b> - HP %d, Clearance L%d. %s\n", r.name, r.hp, r.clr, r.desc))
    end
    return table.concat(out, "\n")
end

function togglePanel(player, value, id)
    local map = {btnRules = "rulesPanel", btnDossier = "dossierPanel"}
    local p = map[id]
    if p then
        PANEL_OPEN[p] = not PANEL_OPEN[p]
        setActive(p, PANEL_OPEN[p])
    end
end
PANEL_OPEN = {}

function closePanel(player, value, id)
    if id == "closeRules" then setActive("rulesPanel", false); PANEL_OPEN.rulesPanel = false end
    if id == "closeDossier" then setActive("dossierPanel", false); PANEL_OPEN.dossierPanel = false end
end

function toggleHud(player, value, id)
    S.panelsHidden = not S.panelsHidden
    refreshAll()
end
