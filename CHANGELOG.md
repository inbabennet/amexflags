# Changelog

## v1.6.3 - 2026-12-29

- Added final clean Goals native and PWA icon artwork.
- Rebuilt and verified the iOS Simulator app and Android debug app.
- Completed clean platform source tests and removed generated build caches.

## v1.6.2 - 2026-12-29

- Completed clean **Goals** platform readiness for web/PWA, iOS, Android,
  and Roblox.
- Verified Android and iOS debug builds.
- Added Roblox server-authoritative Flags round scripts and 59-country data.
- Added privacy and store-readiness documentation.

## v1.6.1 - 2026-12-29

- Added a stable `/goals/` landing page for the clean publishable edition.
- Fixed the Goals PWA start URL and scope.
- Bumped the Goals service-worker cache version.

## v1.6.0 - 2026-12-28

- Added a separate clean publishable **Goals** edition.
- Preserved the original flag-and-globe UX, 2-minute default, configurable
  1-to-10-minute timer, pass, hint, pause, and five-try reveal behavior.
- Added a Flags level framework only; additional levels remain for the child's
  future prompts.
- Added clean PWA, iOS, Android, and Roblox folders.
- Kept the original branded AmEx game unchanged at the repository root.

## v1.5.2 - 2026-12-28

- Restored the original flag-adventure UX and removed the separate education,
  mobile, and Roblox editions.
- Replaced player-facing AmEx, Brighton, and Hove Albion references with
  original world-stadium wording.
- Restored the approved default match length of 2 minutes while keeping the
  configurable 1-to-10-minute choice.

## v1.5.1 - 2026-12-28

- Added an append-only, dated prompt and decision history to `WORKFLOW.md`.
- Preserved the existing workflow loop unchanged.
- Corrected the direction to keep the original flag adventure UX unchanged and
  stop separate capitals, landmarks, iOS, Android, and Roblox editions.

## v1.4.0 - 2026-12-28

- Game time setting on the start screen, 1 to 10 minutes, default 2.
- Fans hold up different world flags in the stands.
- Pass or 5 wrong tries reveals the answer: globe spins to the country, highlights it, shows its name above it, speaks the name aloud when sound is on, then moves to the next flag or ends at full time.

## v1.3.1 - 2026-12-28

- Renamed Flags in Amex to Flags in AmEx, capital E, everywhere players see it.

## v1.3.0 - 2026-12-28

- Renamed the game to Flags in Amex everywhere players see it, including the iPad app name.
- iPad globe navigation fixed: globe fits the screen by default in portrait and landscape, pinch zoom around the fingers with two-finger pan, big zoom buttons, Reset View, and page scroll no longer fights the game.

## v1.2.0 - 2026-12-28

- Placed flags are now small map pins on a pole, capped in screen size, so zooming into Europe no longer covers neighboring countries. Goal moment pops, then shrinks to pin size.
- Installable as Amex Flags on iPad: app icon, standalone full-screen launch, stadium theme colors.
- Offline play after first load with a versioned service worker. New releases update cleanly when online.

## v1.1.1 - 2026-12-28

- Fixed broken flag image in the dock: all 59 flags are inlined into the game file and preloaded, so a real flag always shows.
- Fixed North Pole rendering: Russia crossing the map seam was drawn across the whole map, creating a green disc and rings at the pole. Map drawing and tap detection now handle the seam, northern country shapes are accurate, and Antarctica closes through the South Pole.

## v1.1.0 - 2026-12-28

- Big orange Pass button beside the flag, under Hint, for countries you cannot find or do not know.
- Pass skips the flag with no goal and no try counted, tells you which country it was, and shows the next flag while the clock keeps running.
- Passes are counted and shown on the full-time screen alongside Goals, Tries, and Accuracy.
- Pass is disabled while paused.

## v1.0.0 - 2026-12-28

First playable version.

- American Express Stadium scene with Brighton and Hove Albion signage, floodlights, advertising boards, and light blue jersey fans.
- Humongous 3D globe in the middle of the pitch.
- 59 countries with accurate Natural Earth country shapes and accurate flags.
- Drag the flag onto the globe or tap the correct country to score 1 goal.
- Exactly 2 minutes per match, with a full-time count of goals, tries, accuracy, and countries found.
- Pause button freezes the clock, with Resume and Restart.
- Hint button with 3 levels of help.
- GOAL banner, confetti, jumping arms-up crowd, and cheer sound with mute on correct placements.
- Spin and zoom move only the globe. The stadium and controls stay fixed.
- Touch-first for iPad and phones, mouse works too. No login, no personal data.
