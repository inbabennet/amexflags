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
