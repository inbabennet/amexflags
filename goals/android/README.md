# Goals for Android

Wrap the clean PWA from `../web/` with Capacitor. This is a thin native shell,
not a second implementation of the game.

The parent or guardian owns the Google Play account and approves all store
review, signing, and purchase settings.

The debug app is built by:

```bash
cd android
JAVA_HOME=/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home \
ANDROID_HOME=/opt/homebrew/share/android-commandlinetools \
./gradlew assembleDebug
```
