# Goals Store Readiness

## Web/PWA

- Stable route: `/goals/`
- Game route: `/goals/web/`
- Installable web manifest
- Offline service worker
- Original app icon
- No third-party tracking
- No advertising

## iOS

The iOS project is generated from the shared clean PWA with Capacitor.

Before submission:

- Add parent-owned Apple Developer signing
- Set the final bundle identifier
- Replace generated placeholder app icons
- Complete App Store age rating
- Complete privacy questionnaire
- Add StoreKit only if the parent approves a supporter purchase
- Test on physical iPad and iPhone devices
- Export a signed archive

Suggested age rating starts with **Kids 4+** only after Apple review and
product-policy review.

## Android

The Android project is generated from the shared clean PWA with Capacitor.

Before submission:

- Add parent-owned Google Play signing
- Set the final application identifier
- Replace generated placeholder app icons
- Complete the child-directed app declaration
- Complete the Data Safety questionnaire
- Add Google Play Billing only if the parent approves a purchase
- Test on tablet and phone devices
- Build an AAB for Play Console

## Roblox

The Roblox implementation is separate and server-authoritative.

Before public release:

- Publish to a private Studio test place
- Test mobile, tablet, desktop, and console controls
- Verify answer validation is server-side
- Disable chat capture and collect no player details
- Configure an adult-owned Roblox group
- Complete Roblox experience safety information
- Do not add Game Passes or premium content before parent approval

## Shared release gate

No store or Roblox submission should happen before:

- Parent test-drive approval
- Trademark and branding review
- Privacy policy review
- Android and iOS test builds
- Correct 2-minute and 1–10-minute timer behavior
- Working Hint, Pass, Pause, Resume, full-time, and score behavior
