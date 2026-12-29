# Agent instructions

This repository is for a kid-led game project. It may be worked on by Muse,
Copilot, Cursor, Claude, Codex, or another coding agent.

## Required workflow

Follow [WORKFLOW.md](WORKFLOW.md) exactly. It is not replaced or weakened for
different coding tools.

Before changing code:

1. Confirm the idea is in the game's `READY TO BUILD` section.
2. Explain the exact change and wait for parent approval.
3. Build only the approved change.
4. Test it on the app before shipping.
5. Do not commit or push unless the parent approves shipping.
6. Record shipped versions in `CHANGELOG.md` and the Game Design Log.

Do not read or build ideas that are still in `NEW IDEAS`.

## Repository layout

- The original flag-adventure game remains at the repository root and keeps
  its existing UX.
- The [Goals edition](goals/) is the clean publishable separate edition.
- Do not invent additional levels or platform behavior without the child's
  approved prompt and the normal parent approval process.
- Preserve the original flag-adventure UX, controls, globe, scoring, crowd,
  timers, hints, and pass behavior.

## Implementation rules

- Keep the GitHub Pages friends link stable.
- Preserve offline behavior unless a specific approved change replaces it.
- Prefer small, complete versions.
- Keep child-facing experiences free of accounts, tracking, chat, location
  collection, and direct purchases.
- Add capitals, continents, landmarks, or other learning modes only when the
  child's prompt and the approved `READY TO BUILD` item explicitly request it.
- For Roblox, complete the milestone listed in `WORKFLOW.md` before stopping:
  stadium, globe, flag placement, spin and zoom, controls, answer reveal,
  celebrations, full-time results, and Xbox/controller support.
- Do not add dependencies or build platforms unless the approved task requires
  them.
- Do not install or publish to app stores, Roblox, or other platforms without
  the parent or legal guardian's explicit approval.
- Do not add real names, school names, photos, or location data.

## Validation

For web changes, serve the relevant directory locally and verify:

- The page loads without browser console errors.
- Game controls work by touch and mouse.
- The timer starts, pauses, and stops.
- Scores update correctly.
- The layout works on phone and iPad sizes.
- Offline loading still works after a successful first visit.
