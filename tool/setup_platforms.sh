#!/usr/bin/env bash
# Generates android/ and ios/ and applies LAIT PRO settings. Run on a clean checkout.
set -euo pipefail
ID=com.aistudio.bizconnect.hybr
flutter create --platforms=android,ios --org com.aistudio.bizconnect --project-name lait_pro .
rm -f test/widget_test.dart
# Fail loudly if a Flutter template change made an edit silently do nothing.
need() { grep -qF -- "$1" "$2" || { echo "setup: '$1' not found in $2" >&2; exit 1; }; }
edit() { sed -E "$1" "$2" > "$2.tmp" && mv "$2.tmp" "$2"; }

G=android/app/build.gradle.kts
edit "s/applicationId = \".*\"/applicationId = \"$ID\"/" $G
grep -qF 'applicationIdSuffix' $G || edit 's/^([[:space:]]*)buildTypes \{/&\
\1    getByName("debug") { applicationIdSuffix = ".dev" }/' $G
edit 's/minSdk = .*/minSdk = 24/' $G
need "applicationId = \"$ID\"" $G
need 'applicationIdSuffix = ".dev"' $G
need 'minSdk = 24' $G
M=android/app/src/main/AndroidManifest.xml
edit 's/android:label="[^"]*"/android:label="LAIT PRO"/' $M
grep -qF 'android.permission.INTERNET' $M || edit 's/^<manifest.*>/&\
    <uses-permission android:name="android.permission.INTERNET" \/>/' $M
need 'android:label="LAIT PRO"' $M
need 'android.permission.INTERNET' $M
[ -d android/app/src/main/kotlin/com/aistudio/bizconnect/lait_pro ] || { echo "setup: unexpected Kotlin package path" >&2; exit 1; }
cp -r platform/android/mipmap-* android/app/src/main/res/
cp platform/android/drawable/* android/app/src/main/res/drawable/
cp platform/android/kotlin/MainActivity.kt android/app/src/main/kotlin/com/aistudio/bizconnect/lait_pro/

PBX=ios/Runner.xcodeproj/project.pbxproj
edit "s/PRODUCT_BUNDLE_IDENTIFIER = [^;]*RunnerTests;/PRODUCT_BUNDLE_IDENTIFIER = $ID.RunnerTests;/" $PBX
edit "/RunnerTests/!s/PRODUCT_BUNDLE_IDENTIFIER = [^;]*;/PRODUCT_BUNDLE_IDENTIFIER = $ID;/" $PBX
edit 's/IPHONEOS_DEPLOYMENT_TARGET = [^;]*;/IPHONEOS_DEPLOYMENT_TARGET = 15.0;/' $PBX
need "PRODUCT_BUNDLE_IDENTIFIER = $ID;" $PBX
need 'IPHONEOS_DEPLOYMENT_TARGET = 15.0;' $PBX
[ -f ios/Podfile ] && edit "s/^#? *platform :ios.*/platform :ios, '15.0'/" ios/Podfile
if command -v sips >/dev/null; then
  /usr/libexec/PlistBuddy -c "Set :CFBundleDisplayName LAIT PRO" ios/Runner/Info.plist
  P=ios/Runner/Info.plist
  /usr/libexec/PlistBuddy -c "Delete :CFBundleLocalizations" $P 2>/dev/null || true
  /usr/libexec/PlistBuddy -c "Add :CFBundleLocalizations array" $P
  for code in ar en fr es ru zh de tr it pt ja ko hi id sw nl pl sv ur vi; do
    /usr/libexec/PlistBuddy -c "Add :CFBundleLocalizations: string $code" $P
  done
  for f in ios/Runner/Assets.xcassets/AppIcon.appiconset/*.png; do
    size=$(sips -g pixelWidth "$f" | awk '/pixelWidth/{print $2}')
    sips -z "$size" "$size" platform/ios_icon.png --out "$f" >/dev/null
  done
fi
