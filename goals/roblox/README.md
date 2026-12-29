# Goals for Roblox

The Roblox edition keeps the original flag-to-country goal mechanic and uses
original stadium art, original crowds, and no commercial trademarks.

It starts with the Flags level. Future levels such as capitals or landmarks
must come from the child's approved prompts and be added one at a time.

The first implementation should use:

- Original 3D globe
- Original world stadium
- Drag or touch-compatible answer controls
- 1–10-minute configurable rounds
- 2-minute default
- Hint, Pass, Pause, and score feedback
- Server-authoritative answer validation
- The Flags level data is in `GoalsData.lua`.
- `GoalsServer.server.lua` validates answers and runs timed rounds.
- `GoalsClient.client.lua` provides the touch and desktop answer interface.

## Latest visual update

`GoalsServer.server.lua` creates an original stadium, pitch, light-blue
crowd stands, and a large globe automatically. `GoalsClient.client.lua`
hides the avatar and switches to a presentation camera so the test place
shows the game scene instead of a default Roblox character.

## Build status

The current source is a complete single-player Flags build:

- Original stadium, pitch, globe, and light-blue fan stands
- 59 clickable country markers
- 1–10-minute match selector
- Timer, Pause, Resume, Hint, and Pass
- Five tries reveal the answer
- Goals, passes, accuracy, and full-time reporting
- Xbox Menu/Start pause binding
- Desktop, touch, and controller-friendly buttons
- No child accounts, chat, location, or purchase logic

## Rigorous implementation audit

Verified in source:

- Stadium, pitch, stands, globe, and 59 coordinate markers
- Touch/mouse drag flag UI
- Mouse wheel zoom
- Mouse/right-drag globe orbit
- Xbox thumbstick orbit and zoom bindings
- Xbox pause and answer selection
- Confetti and crowd pulse
- Timer, hint, pass, wrong tries, and full-time payload

Not yet verified or absent:

- Accurate country boundary meshes
- Globe surface sphere/country transform accuracy
- Precise drag-to-country hit testing
- Spoken answer reveal
- Exact globe-to-country camera reveal
- Xbox physical testing

## One-test build verification

Keep Rojo connected and run:

```bash
cd goals
npm test
```

Then open one private Studio test and verify:

1. Start screen
2. Timer
3. Correct and wrong answers
4. Hint and Pass
5. Pause and Resume
6. Five wrong tries
7. Full-time results
8. Xbox Menu/Start pause

The next run needs no script copy/paste. Rojo Live Sync sends source updates
directly into the private Roblox Studio place.

## Current implementation boundary

The Roblox build is not yet a full visual parity port of the web game.

Implemented:

- Stadium, pitch, stands, globe, and 59 country markers
- Single-player round shell
- Timer and configurable minutes
- Hint, Pass, Pause, and Resume
- Answer choices and goal counting
- Five-try answer reveal
- Full-time scoring payload
- Xbox Menu/Start pause binding

Not yet implemented:

- Drag the flag onto an exact globe country
- Accurate world-country map boundary surfaces
- Globe spin and zoom
- Flag pin/goal pop
- Confetti and crowd cheer animation
- Spoken answer reveal
- Globe camera traveling to reveal a country
- Full-time country chips

## Automated Studio sync

The recommended setup is Rojo. Install the Rojo Studio plugin and Rojo CLI,
then run the project from the repository:

```bash
cd goals/roblox
rojo serve default.project.json
```

In Roblox Studio:

1. Open the Rojo plugin.
2. Select **Connect**.
3. Confirm the host is `localhost`.
4. Keep Studio open for Live Sync.
5. Edit the Lua files in VS Code or Studio.
6. Test with **Test > Play**.
7. Do not publish publicly until parent approval.

Rojo should map:

- `GoalsData.lua` to `ReplicatedStorage/Modules/GoalsData`
- `GoalsServer.server.lua` to `ServerScriptService/GoalsServer`
- `GoalsClient.client.lua` to `StarterPlayer/StarterPlayerScripts/GoalsClient`

## Latest Studio fix

The Roblox module must use assignment syntax for the two table functions:

```lua
GoalsData.RandomCountry = function()
  -- ...
end

GoalsData.MakeChoices = function(answer)
  -- ...
end
```
