# GeoGoal Academy - Android

The Android edition should wrap `../web/` with Capacitor. It must be published
by a parent or guardian-owned Google Play account.

## Initial setup

```bash
cd worldflags/android
npm install
npx cap add android
npx cap sync android
npx cap open android
```

Required checks:

- Application ID owned by the publisher
- Google Play Data Safety disclosure
- Google Play Billing only for a parent-managed supporter purchase
- Child-directed app declarations
- Original icon and screenshots
- Purchase restore behavior
- No third-party tracking SDK
- No chat, location, microphone, or contacts permission

The optional one-time supporter purchase may add longer practice timers,
cosmetic goal effects, and extra region packs. It must never unlock correct
answers or improve scores.
