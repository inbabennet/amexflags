# Amex Flags

A soccer flag matching game set at the American Express Stadium, home of Brighton and Hove Albion.

## Separate education edition

The original game remains at the repository root. The new trademark-free
elementary geography edition, **GeoGoal Academy**, is in
[`worldflags/`](/Users/abinathabbennet/workspace/amexflags/worldflags/).
It includes separate web, iOS, Android, and Roblox launch folders.

Coding agents—including Muse—should follow [WORKFLOW.md](WORKFLOW.md) and
[AGENTS.md](AGENTS.md). The approval and test process stays the same regardless
of which tool writes the code.

The trademark-free education edition and its architecture are documented in
[`worldflags/ARCHITECTURE.md`](/Users/abinathabbennet/workspace/amexflags/worldflags/ARCHITECTURE.md).

A flag is shown. Place it on the correct country on the 3D globe in the middle of the stadium to score a goal. You have 2 minutes. At full time, the game counts how many you got correct. Fans in light blue jerseys cheer when a flag lands in the right spot.

## How to play

- Drag the flag onto the globe, or tap the correct country.
- Drag to spin the globe. Pinch, scroll, or use the zoom buttons to zoom. Only the globe moves, the stadium stays fixed.
- Use Pause when you need thinking time. The clock stops.
- Use Hint if you are stuck.
- Use Pass to skip a country you cannot find or do not know. It tells you which country it was, and the clock keeps running.
- Correct country scores 1 goal. At full time you see goals, tries, accuracy, and the countries you found.

## Tech notes

- Single self-contained `index.html`, no build step, no login.
- Country shapes use real Natural Earth boundaries from world-atlas.
- Flags use real flag images keyed by ISO country code.
- Designed for touch on iPad and phones, and works with a mouse.

## Versions

See `CHANGELOG.md`. The workflow for new versions is in `WORKFLOW.md`.
