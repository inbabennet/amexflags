# GeoGoal Academy Architecture

## Product position

GeoGoal Academy is an original elementary geography product, independent of
the existing AmEx game and of all football clubs, stadiums, competitions, and
commercial brands.

The existing AmEx game remains the reference implementation at the repository
root. GeoGoal is isolated below `worldflags/` so agents can improve or release
one edition without changing the other.

## Platform strategy

| Platform | Launch role | Technical shell | State and answers |
|---|---|---|---|
| Web/PWA | Primary reference and lowest-cost launch | HTML, CSS, JavaScript, service worker | Local in-browser state |
| iOS | Native store distribution | Capacitor wrapping the shared PWA | Local state initially |
| Android | Native store distribution | Capacitor wrapping the shared PWA | Local state initially |
| Roblox | Social and discovery edition | Roblox Studio, Lua, Remotes, server scripts | Authoritative server state |

The web edition is the source of truth for product behavior. iOS and Android
are thin distribution shells. Roblox is a separate gameplay implementation,
not a one-to-one source-code port.

## Monorepo boundaries

```text
worldflags/
  web/
    index.html
    manifest.webmanifest
    icon.svg
    sw.js
  ios/
    capacitor.config.json
    ios/
  android/
    capacitor.config.json
    android/
  roblox/
    GeoGoalData.lua
    GeoGoalServer.server.lua
    GeoGoalClient.client.lua
  test.js
  package.json
```

Rules:

- `web/` owns the browser experience and PWA behavior.
- `ios/` and `android/` contain native shells only.
- `roblox/` contains all Roblox-specific code and place setup.
- No platform may depend on private or generated files from another platform.
- No platform may use real-club or commercial-trademark assets.

## Shared product domain

Every edition uses the same conceptual entities:

```text
Place
  id
  country
  flag
  capital
  continent
  landmark

Question
  mode
  prompt
  visual
  choices
  answer

Round
  durationSeconds
  score
  streak
  correctCount
  attempts
  remainingSeconds
```

The canonical first-Party data set is a small reviewed geography dataset.
Before adding more countries or facts, an agent must verify:

- Capitalization and official short names
- Current capital names
- Regional classification
- Flag assets or emoji rendering
- Landmark-to-country association
- Reading difficulty for elementary students

## Web state machine

```text
Menu -> Playing -> FullTime
           |
           +--> Menu

Playing
  startRound(duration)
  nextQuestion()
  submitAnswer(answer)
  tick(deadline)
  finishRound()
```

The web timer is deadline-based so background tabs and throttled timers do not
extend match length. Answer locking prevents one tap or accidental double-tap
from scoring twice. The selected mode is session-only until persistence is
explicitly approved.

## Offline behavior

The PWA shell, app manifest, icon, and core game must be cached after a
successful first visit. Service-worker navigation handling is network-first;
static assets use the cache fallback and avoid claiming to provide data that
has not been cached.

Content updates require a cache version bump. Native wrappers consume synced
web assets and do not need a separate service worker.

## Roblox architecture

Roblox uses a server-authoritative round:

```text
Server:
  creates round
  selects question
  sends choices to clients
  validates RemoteEvent answer
  emits result

Client:
  shows question and choices
  sends one answer
  shows feedback
  never calculates the correct answer
```

`GeoGoalData.lua` owns the geography seed and question generation.
`GeoGoalServer.server.lua` owns round state and answer validation.
`GeoGoalClient.client.lua` owns the user interface and client presentation.

The first private place should be a single 2-minute room. Public matchmaking,
leaderboards, accounts, DataStores, chat capture, and cloud persistence are
not launch dependencies.

## Security and privacy

Launch requirements:

- No accounts, names, school names, photos, precise location, or chat capture
- No analytics or tracking SDK without explicit parent and child-safety review
- No ad SDK during the first launch
- No purchases accessible directly to a child
- No remote answers or score advantages in supporter features
- No third-party network dependency for the core learning loop
- External links, if later added, require a separate adult-facing context

Roblox answer validation remains server-side. Web and native modes do not trust
saved scores or supporter state for security.

## Monetization boundary

The initial free editions must be complete learning experiences.

Allowed supporter benefits:

- Extra region packs
- Cosmetic goal effects
- Alternate original stadium or world themes
- Longer practice timers
- Supporter badge

Disallowed supporter benefits:

- Correct-answer hints that reduce learning effort
- Hidden answers
- Score multipliers
- Paid retries
- Randomized rewards
- Loot boxes
- Child-directed purchase prompts

iOS and Android must use StoreKit and Google Play Billing. Roblox must use a
Game Pass. Web monetization is optional and adult-directed.

## Testing levels

Required checks:

1. Static repository checks run with `npm test`.
2. Web behavior is tested in desktop, phone, tablet, and offline modes.
3. iOS is tested in Simulator and on a real iPad before submission.
4. Android is tested on emulator and physical-phone/tablet profiles.
5. Roblox is tested in a private place with one and several players.
6. Trademark and age-policy review is completed before public release.

## Finalized build sequence

1. Stabilize and test the web/PWA version.
2. Use Android and iOS native shells around the tested web assets.
3. Build and test the Roblox vertical slice separately.
4. Add each learning mode in one approved change at a time.
5. Add only an optional adult-supported purchase after the free loop is stable.
6. Complete store and legal review before public distribution.

No platform may publish ahead of a test-drive approval under `WORKFLOW.md`.
