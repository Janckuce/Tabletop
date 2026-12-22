from harness import *
import sys, collections
diff=sys.argv[1]; n=int(sys.argv[2])
agg=collections.Counter(); cnt=0
for seed in range(1,n+1):
    lua=make(True,0); g=lua.globals(); g.onLoad('')
    lua.execute("""
    STAT = {breaks=0, e3=nil, pushes=0, cardpush=0, adv=0}
    local _pb = pushBack
    pushBack = function(fid,n,why) if why then STAT.cardpush = STAT.cardpush + 1 else STAT.pushes = STAT.pushes + 1 end return _pb(fid,n,why) end
    local _ad = advance
    advance = function(fid,n,why) STAT.adv = STAT.adv + 1 return _ad(fid,n,why) end
    local _dc = drawCard
    drawCard = function() if S.drawn == 30 then STAT.e3 = depth() end return _dc() end
    """)
    lua.execute('math.randomseed(%d)'%(seed*7919+13)); g.startGame(diff); S=g.S; st=g.STAT
    if S.result in ('stalemate','occupied'):
        cnt+=1
        agg['e3depth']+=st.e3 or 0; agg['pushes']+=st.pushes; agg['cardpush']+=st.cardpush; agg['adv']+=st.adv
print(cnt, {k: round(v/cnt,1) for k,v in agg.items()})
