from harness import *
import sys
diff=sys.argv[1]; seeds=[int(x) for x in sys.argv[2:]]
for seed in seeds:
    lua=make(True,0); g=lua.globals(); g.onLoad('')
    lua.execute("""
    HIST = {}
    local _et = endTurn
    endTurn = function()
        table.insert(HIST, string.format('T%02d L%d St%d F%2d | I%d air%d us%d cas%d | C%d M%d B%d | deep%d', S.turn, S.lmor, S.stab, S.fund, S.imor, S.air, S.us, S.icas, S.p.COAST, S.p.MOUNT, S.p.BEKAA, deep()))
        return _et()
    end""")
    lua.execute('math.randomseed(%d)'%(seed*7919+13)); g.startGame(diff); S=g.S
    H=g.HIST
    for i in range(1,len(H)+1): print(H[i])
    print(S.result, S.turn); print('---')
