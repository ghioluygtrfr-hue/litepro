# LAIT PRO (Flutter) — Phase 1
Separate from the Android project. Keep this repository private.
1. Firebase console (same project): add an iOS app `com.aistudio.bizconnect.hybr` and an Android app `com.aistudio.bizconnect.hybr.dev`.
2. Codemagic: add the `FB_*` values as secure variables in group `firebase`; add an App Store Connect API key named `LAIT_PRO_ASC`; set up iOS signing.
3. App Store Connect: create the app record with the same bundle ID.
4. Run `android-check` first, then `ios-testflight`.

Release Android signing is not configured yet.
Importing the old theme/language works only when the app updates the original
package in place; the `.dev` build cannot read the original app's settings.
