# Huff N' Puff Cabinet & World (v3)

Double-click **`Play.bat`** on Windows to launch the game cleanly in your browser (starts a local server automatically with zero installs so all transparent frame/house cutouts work properly). Keep the small launcher window open while playing, and close it when done.

## Controls
- **Spin / Slam Stop:** Click the gold `SPIN` button or press `Space`
- **Auto Spin:** `AUTO` button or `A` (stops with `STOP` or `Esc`)
- **Bet:** `BET`, `MAX`, `+`/`-`, or `ArrowUp` / `ArrowDown` / `M`
- **Hitboxes Overlay:** `⬜ Hitboxes` or `H`
- **Drag-to-Fit Screens:** `🎯 Fit Screens` (drag boxes to move, drag bottom-right corner to resize; auto-saves to IndexedDB)
- **Demo Bonus:** `📊 Math` → `🎁 Demo Free Spins`

## Shared World Save (`localStorage: huff_world_profile_v1`)
Credits, stats, progressive jackpots, Hard Hat frames, and earned building materials (`straw`, `wood`, `brick`) persist automatically so the upcoming **Claimable Map / Farm / City / Custom Home / Personal Casino** can connect directly to this slot via `window.HuffWorldBridge`.

## Assets
- `assets/cabinet-room.webp`
- `assets/topbox-banner.webp`
- `assets/symbols-5x3.webp` (transparent 5×3 sprite sheet)
- `assets/huff-n-puff-artpack.json`
