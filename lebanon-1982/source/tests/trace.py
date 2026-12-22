from harness import *
import sys
diff=sys.argv[1]; seeds=[int(x) for x in sys.argv[2:]]
for seed in seeds:
    lua=make(True,0); g=lua.globals(); g.onLoad('')
    lua.execute("""
    HIST = {}
    local _et = endTurn
    endTurn = function()
        table.insert(HIST, string.format('%02d %-9s M%d F%d dep%d us%d resv%d res%d | C%d M%d B%d | LF%d PSP%d AM%d LNM%d LAF%d rev%d', S.drawn, S.card, S.lmor, S.fund, S.dep, S.us, S.resv, S.res, S.p.COAST, S.p.MOUNT, S.p.BEKAA, S.unrest.LF, S.unrest.PSP, S.unrest.AMAL, S.unrest.LNM, S.unrest.LAF, revolts()))
        return _et()
    end""")
    lua.execute('math.randomseed(%d)'%(seed*7919+13)); g.startGame(diff); S=g.S
    H=g.HIST
    for i in range(1,len(H)+1): print(H[i])
    print(S.result, S.turn); print('---')
