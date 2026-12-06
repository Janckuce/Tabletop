# SCP: Site-19 Lockdown (Tabletop Simulator)

A cooperative SCP Foundation containment game for 1-6 players.

## Play
1. Copy `SCP Site-19 Lockdown.json` and `SCP Site-19 Lockdown.png` into
   `Documents/My Games/Tabletop Simulator/Saves`.
2. In TTS: **Games -> Save & Load**, then load *SCP: Site-19 Lockdown*. The board builds itself in a few seconds.
3. Pick a difficulty and claim agents (click to claim for your seat colour), then press **START**.

The table art in `art/` is loaded straight from this repository, so everyone in a multiplayer game
sees it. **Keep this folder at this path on `main`**, or the in-game images break.
If GitHub is unreachable, the host can press **Art pack: OFF** on the setup screen to use built-in pieces.

## Contents
- `art/rooms/` - 20 floor tiles (512x512)
- `art/figs/` - 6 agent and 7 SCP standees (512x1024, transparent)
- `source/` - Global Lua script, XML UI, and the Python scripts that generated the art

## Licence
Based on the SCP Foundation (https://scp-wiki.wikidot.com), licensed CC BY-SA 3.0. The original SCP
articles belong to their respective authors. This game, its text, script and art are released under
CC BY-SA 3.0 (https://creativecommons.org/licenses/by-sa/3.0/).
