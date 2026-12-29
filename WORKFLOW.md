# Game workflow

This is the loop for every new version. The goal: ideas are never lost, every version is saved in GitHub, and the friends link never changes.

## Roles

- Designer and playtester: writes ideas in the Game Design Log Google Doc, plays each version, says what to change next.
- Parent: owns the Muse, GitHub, and Google accounts. Approves every build and every push. Test drives each version before it ships.
- Muse: pulls ideas from the Doc, builds the change, checks it, pushes the approved version to this repo, and records the version.

## The loop

1. **Write it down.** New ideas go in the Doc under NEW IDEAS. When an idea is wanted in the game, it moves to READY TO BUILD.
2. **Pull.** Parent says "pull latest" in Muse. Muse reads only the READY TO BUILD section and shows the exact change it will make.
3. **Approve.** Nothing is built until the parent says yes to that exact change.
4. **Build and check.** Muse builds the change and verifies it: game starts, flags and maps accurate, globe spins and zooms on its own, pause freezes the clock, correct placement scores and the crowd cheers, full-time count works.
5. **Test drive.** Parent plays the new version first. Fixes happen here, before the designer sees it.
6. **Ship.** On the parent's yes, Muse pushes the version to this repo with a version commit message, for example `v1.1.0: add penalty shootout bonus`. GitHub Pages updates the same link automatically.
7. **Record.** Muse adds the version to CHANGELOG.md and to the BUILT section of the Game Design Log, with what changed and the date. Built ideas move out of READY TO BUILD.

## Rules that keep it durable

- Code lives in this GitHub repo, never only in a chat. A lost chat loses nothing.
- The friends link is the GitHub Pages link for this repo. It stays the same for every version.
- No real names, school, photos, or location in the game, the Doc, or this repo.
- The iPad is play and design only: game link and the Design Log, signed into the supervised child account. No Muse or GitHub login on the iPad.
- One change at a time, approved, test driven, then shipped. Small versions, often.

## Prompt and decision history

This section is append-only. It records the product decisions and original
requests made for the project so that a future kid, parent, or coding agent can
understand why choices were made. It does not replace the approval loop above.

### 2026-12-28

- User: "This is a game my kid built.. I want to explore all ways to monetize it."
- User: "what about roblocks? Can we do a free edition and then a premium edition with no ads? Come up with a plan on what platforms , how much money is needed etc."
- User: "ios and android apps?"
- User: "I built this entire app in muse.. so don't add build costs , just the outside costs"
- User: "don't want any trademarks at this time.."
- User: "Can you start building these versions?"
- User approved separate folders and asked for a full implementation across
  options: "choice=6 but make sure to keep this version as is. Maybe create
  separate folders for each option. name=We want to add more levels like
  capitals and other things related to geography for Elementary kids. come up
  with a catchy name for this .."
- User: "Read the workflow.md file. That workflow should not change.. that is how my kid will build the app"
- User: "I should be able to build this with any coding agent like this one including muse."
- User: "Where are we ?"
- User approved the all-platform testing milestone: "Lets keep building for all
  platforms." and selected commit and push after test-drive approval.
- User: "what should I install for these?"
- User: "xcode-select: error: invalid developer directory '/Applications/Xcode.app/Contents/Developer'"
- User: "1. Android Studio - give me the link for this."
- User: "do I have apple chip or intel chip?"
- User: "give me the roblox studio link"
- User: "done these.. push the change to remote repo so we don't lose any work.. document the architecture and stuff.."
- User requested a studio-level architecture and design review:
  "do a round of reviews on the architecture, workflow documentation and think
  like a gaming studio CEO, CTO, distinguished engineers, gaming specialists
  from top gaming studios and finalize the architecture and designs."
- User: "I installed all 3 for roblox, android and xcode"
- User: "Remember to save all of my son's original prompts in the workflow
  document as history with dates"

### Decision record

- Keep the original AmEx game unchanged at the repository root.
- Build a separate trademark-free product named "GeoGoal Academy".
- Add flags, capitals, continents, and landmarks for elementary geography.
- Keep web/PWA, iOS, Android, and Roblox as isolated platform implementations.
- Keep the workflow approval loop unchanged.
- Make every coding agent follow `AGENTS.md` and `WORKFLOW.md`.
- Keep the first editions ad-free and tracker-free.
- Do not sell answers or gameplay advantages.
