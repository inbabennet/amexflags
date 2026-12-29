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
