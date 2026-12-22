import sys, json, random, collections
from lupa import LuaRuntime

SRC = open('/home/claude/build/out/global.lua').read()

def make(headless=True, seed=0):
    lua = LuaRuntime(unpack_returned_tuples=True)
    g = lua.globals()
    g.HEADLESS = headless
    lua.execute("""
    JSON = {}
    Wait = {frames=function(f,n) f() end, time=function(f,t) end}
    UI = {setValue=function() end, setAttribute=function() end}
    Notes = {getNotebookTabs=function() return {} end, addNotebookTab=function() end, editNotebookTab=function() end}
    function broadcastToAll() end
    function broadcastToColor() end
    _objs = {}
    _n = 0
    function mkobj()
        _n = _n + 1
        local o = {guid = 'g'.._n}
        o.getGUID=function() return o.guid end
        o.getBoundsNormalized=function() return {size={x=1,y=1,z=1}} end
        o.getScale=function() return {x=1,y=1,z=1} end
        o.setScale=function() end
        o.setPosition=function() end
        o.setPositionSmooth=function() end
        o.setLock=function() end
        o.setName=function() end
        o.setDescription=function() end
        o.destruct=function() _objs[o.guid]=nil end
        _objs[o.guid]=o
        return o
    end
    function spawnObjectData(t) local o = mkobj(); if t.callback_function then t.callback_function(o) end; return o end
    function getObjectFromGUID(g) return _objs[g] end
    """)
    g.JSON.encode = lambda t: json.dumps(lua_to_py(t))
    lua.execute(SRC)
    lua.execute("math.randomseed(%d)" % seed)
    return lua

def lua_to_py(t):
    if hasattr(t, 'items'):
        d = dict(t.items())
        if d and all(isinstance(k, int) for k in d): return [lua_to_py(d[k]) for k in sorted(d)]
        return {str(k): lua_to_py(v) for k, v in d.items()}
    return t

def run(diff='normal', seed=0):
    lua = make(True, seed)
    g = lua.globals()
    g.onLoad("")
    lua.execute("math.randomseed(%d)" % (seed * 7919 + 13))
    g.startGame(diff)
    S = g.S
    return S.result, S.drawn, dict(S.p.items()), S.lmor, S.resv, S.dep

if __name__ == '__main__':
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 200
    for diff in ['easy', 'normal', 'hard']:
        c = collections.Counter(); turns = []; im = []; lm=[]
        for s in range(n):
            r, t, p, l, i, st = run(diff, s + 1)
            c[r] += 1; turns.append(t); im.append(i); lm.append(l)
        print(diff, dict(c), 'avg end turn %.1f' % (sum(turns)/n), 'avg resolve %.1f morale %.1f' % (sum(im)/n, sum(lm)/n))
