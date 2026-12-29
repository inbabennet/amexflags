# GeoGoal Academy

GeoGoal Academy is an original, trademark-free geography game for elementary
students. The existing AmEx game remains unchanged at the repository root.
This directory contains the separate web/PWA version and platform launch
folders.

## Editions

- `web/` - The first complete education edition
- `ios/` - iOS wrapper configuration
- `android/` - Android wrapper configuration
- `roblox/` - Roblox Studio implementation plan and starter scripts

For the finalized technical and product decisions, read:

- [ARCHITECTURE.md](ARCHITECTURE.md)
- [PRODUCT_DESIGN.md](PRODUCT_DESIGN.md)

## Test all platform preparation

From this directory:

```bash
npm test
npm run serve
```

Open `http://localhost:3000` for the web/PWA test. Then test the PWA on a
phone or tablet, the iOS wrapper in Xcode, the Android wrapper in Android
Studio, and the Roblox scripts in a private Studio test place.

## Learning modes

1. Flag Sprint: match flags to countries.
2. Capital Quest: match countries to capitals.
3. Continent Sort: place countries in the correct region.
4. Landmark Hunt: match famous places to countries.

The free edition includes the complete Flag Sprint and a daily practice round.
The optional supporter edition is configured for extra practice packs and
cosmetics, never for answers or score advantages.
