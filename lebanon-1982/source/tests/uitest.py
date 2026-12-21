from harness import *
import json
class P: color = "White"
def play(diff, seed, roundtrip_at=6):
    lua = make(False, 0); g = lua.globals()
    vals = {}
    g.UI.setValue = lambda i, v: vals.__setitem__(i, v)
    lua.execute("_decode = nil")
    g.JSON.decode = lambda s: lua.table_from(json.loads(s)) if False else None
    g.onLoad("")
    lua.execute("math.randomseed(%d)" % (seed * 31 + 7))
    g.uiClick(P(), "", "diff_" + diff)
    g.uiClick(P(), "", "startBtn")
    clicks = 0
    while g.S.stage != "over" and clicks < 3000:
        st = g.S.stage; clicks += 1
        if st in ("event", "report"):
            e = g.eventById(g.S.pending) if st == "event" else None
            if e is not None and e.opts is not None: g.uiClick(P(), "", "evOpt%d" % (1 + clicks % 2))
            else: g.uiClick(P(), "", "evOk")
        elif st == "leb":
            r = g.lebAIChoose()
            a, arg = (r if isinstance(r, tuple) else (r, None))
            if a is None: g.uiClick(P(), "", "endBtn"); continue
            bid = {"attack": "atk_", "fortify": "fort_", "negotiate": "neg_"}.get(a)
            g.uiClick(P(), "", (bid + arg) if bid else "btn_" + a)
        if g.S.turn == roundtrip_at and st == "leb":
            saved = g.onSave()
            # round trip through Python JSON like TTS would
            d = json.loads(saved)
            assert d["turn"] == roundtrip_at
            roundtrip_at = -1
    return g.S.result, g.S.turn, clicks, vals.get("statusText"), vals.get("fr_COAST"), vals.get("overTitle")

for diff in ["easy", "normal", "hard"]:
    for seed in range(1, 6):
        print(diff, seed, play(diff, seed))
