# Goals

Goals is the clean, publishable edition of the original flag adventure.

It preserves the original UX and mechanics:

- 3D globe in an original world stadium
- Flag matching with drag or tap
- 1–10-minute configurable matches
- 2-minute default
- Hint, Pass, Pause, and Resume
- Five tries before the answer is revealed
- Goal, crowd, confetti, accuracy, and full-time feedback

## Level framework

The first release contains the **Flags** level. The framework is ready for the
child to add future levels through his own prompts. No capitals, landmarks,
continents, or other levels are invented here.

## Platforms

- `web/` — PWA reference implementation
- `ios/` — iOS wrapper shell
- `android/` — Android wrapper shell
- `roblox/` — Roblox edition folder

The clean edition has no club, stadium, sponsor, competition, or commercial
trademark branding.

## Store and release

See [PRIVACY_POLICY.md](PRIVACY_POLICY.md) and
[STORE_READINESS.md](STORE_READINESS.md) before any public submission.

## Build status

- Web/PWA: route and source checks pass
- Android: debug APK builds successfully
- iOS: Xcode Simulator build succeeds
- Roblox: complete Flags data and server/client scripts are present

Store signing, account setup, store listings, and public publishing remain
parent-controlled actions rather than repository build steps.
