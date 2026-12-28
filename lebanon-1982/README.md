# Cedars Under Fire (Tabletop Simulator)

A solitaire game in the style of Twilight of the Double Eagle: you defend Lebanon from June 1982 to June 1985.
A 42-card event deck in three eras drives the war. Three Israeli armies advance down the Coastal, Mountain and
Bekaa roads to Beirut; each card gives you actions to push them back, call in Syrian brigades (at the cost of
Syrian Dependency), appeal to Washington, and keep five factions from revolt.

## Results
- **Total victory**: you take two of Haifa, Safed and Tiberias (Israel reduced to a rump state).
- **Minor victory**: by June 1985 every Israeli army is back at its border strip (stalemate).
- **Defeat**: Israel still holds Lebanese towns beyond the border strip, or Lebanon becomes a Syrian protectorate.
- **Total defeat**: an Israeli army enters Beirut, Morale hits 0, or three factions revolt.

## Play
1. Copy `Cedars Under Fire.json` and `Cedars Under Fire.png` into
   `Documents/My Games/Tabletop Simulator/Saves` (on Linux with Proton, the Saves folder inside the Proton prefix).
2. In TTS: **Games -> Save & Load**, load *Cedars Under Fire*. The board builds itself in a few seconds.
3. Pick a difficulty and press **START THE WAR**, then **DRAW CARD**. If the map is upside down, press **Flip board**.

Rules: the Notebook tab *Cedars - Rules*, or `Cedars Under Fire - Rules.pdf`. Every turn is recorded in the
Notebook tab *Cedars - Chronicle*.

The art in `art/` is loaded straight from this repository. **Keep this folder at this path on `main`.**

## Source
`source/` holds the generators: `make_board.py` (map from Natural Earth data), `make_cards.py` (the 42 event cards, read from the engine), `engine.lua` (rules, all 42 cards, UI logic),
`build_save.py` (builds `global.lua`, `global.xml` and the save), `make_rules.py` (PDF), and `tests/`
(headless Lua simulations with lupa).

Map data: Natural Earth (public domain). Game design, art and code are original.
