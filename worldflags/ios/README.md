# GeoGoal Academy - iOS

The iOS edition should wrap `../web/` with Capacitor. It must be published
by a parent or guardian-owned Apple Developer account.

## Initial setup

```bash
cd worldflags/ios
npm install
npx cap add ios
npx cap sync ios
npx cap open ios
```

Required checks:

- Bundle ID owned by the publisher
- Privacy nutrition label
- StoreKit support only for a parent-managed supporter purchase
- Age-rating and children-category declarations
- Original icon and screenshots
- Restore Purchases
- No third-party tracking SDK
- No chat, location, microphone, or contacts permission

The optional one-time supporter purchase may add longer practice timers,
cosmetic goal effects, and extra region packs. It must never unlock correct
answers or improve scores.
