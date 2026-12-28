from harness import *
import json
class P: color = "White"
def play(diff, seed):
    lua = make(False, 0); g = lua.globals()
    vals = {}
    g.UI.setValue = lambda i, v: vals.__setitem__(i, v)
    g.onLoad("")
    lua.execute("math.randomseed(%d)" % (seed * 31 + 7))
    g.uiClick(P(), "", "diff_" + diff); g.uiClick(P(), "", "startBtn")
    clicks = 0; saved_ok = False
    while g.S.stage != "over" and clicks < 4000:
        st = g.S.stage; clicks += 1
        if st == "draw": g.uiClick(P(), "", "drawBtn")
        elif st == "choice": g.uiClick(P(), "", "cOpt%d" % (1 + clicks % 2))
        elif st == "act":
            if g.S.drawn == 12 and not saved_ok:
                d = json.loads(g.onSave()); assert d["drawn"] == 12; saved_ok = True
            r = g.lebAIChoose(); a, arg = (r if isinstance(r, tuple) else (r, None))
            if a is None: g.uiClick(P(), "", "endBtn"); continue
            bid = {"offensive": "off_", "brigade": "brig_", "concede": "con_", "repress": "rep_"}.get(a)
            g.uiClick(P(), "", (bid + arg) if bid else "btn_" + a)
    lua.execute("_ours = 0 for _, o in ipairs(getAllObjects()) do if isOurs(o) then _ours = _ours + 1 end end")
    return g.S.result, g.S.drawn, clicks, vals.get("overTitle"), vals.get("curCard", "")[:70], "card objects:", g._ours, "deck left:", sum(1 for o in g.getAllObjects().values() if o.type == 'Deck' and o.gm == 'cuf:deck' for _ in [0])
for diff in ["easy", "normal", "hard"]:
    for seed in range(1, 6):
        print(diff, seed, play(diff, seed))
