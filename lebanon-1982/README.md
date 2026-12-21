# Cedars Under Fire (Tabletop Simulator)

A solo wargame: you lead Lebanon, the computer leads Israel, from the invasion of June 1982 to June 1985.
Three tug-of-war fronts (Coastal Road, Mountain Road, Bekaa Valley), five Lebanese factions, Syria, the PLO,
Iran and US pressure, and 30+ historical events, some with choices.

## Results
- **Total victory**: you take two of Haifa, Safed and Tiberias (Israel reduced to a rump state).
- **Minor victory**: by June 1985 Israel holds no more than the border strip (stalemate).
- **Defeat**: Israel still holds Lebanese towns beyond the border strip (occupation).
- **Total defeat**: Lebanon reduced to a rump state.

## Play
1. Copy `Cedars Under Fire.json` and `Cedars Under Fire.png` into
   `Documents/My Games/Tabletop Simulator/Saves` (on Linux with Proton, the Saves folder inside the Proton prefix).
2. In TTS: **Games -> Save & Load**, load *Cedars Under Fire*. The board builds itself in a few seconds.
3. Pick a difficulty and press **START THE WAR**. If the map is upside down, press **Flip board**.

Rules: the Notebook tab *Cedars - Rules*, or `Cedars Under Fire - Rules.pdf`. Every turn is recorded in the
Notebook tab *Cedars - Chronicle*.

The art in `art/` is loaded straight from this repository. **Keep this folder at this path on `main`.**

## Source
`source/` holds the generators: `make_board.py` (map from Natural Earth data), `engine.lua` (rules, AI, UI logic),
`build_save.py` (builds `global.lua`, `global.xml` and the save), `make_rules.py` (PDF), and `tests/`
(headless Lua simulations with lupa).

Map data: Natural Earth (public domain). Game design, art and code are original.
