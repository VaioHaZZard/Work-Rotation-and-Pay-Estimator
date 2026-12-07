#!/usr/bin/env bash
# Builds dist/Work-Rotation.apk from ../index.html with the Android SDK build tools (no Gradle).
# Needs: ANDROID_HOME (default /opt/android-sdk) with platforms;android-34 and build-tools;34.0.0, plus a JDK.
# Usage: VERSION_CODE=1 VERSION_NAME=1.0 bash android/build.sh
set -euo pipefail
cd "$(dirname "$0")"
SDK="${ANDROID_HOME:-/opt/android-sdk}"; BT="$SDK/build-tools/34.0.0"; JAR="$SDK/platforms/android-34/android.jar"
KS="${KEYSTORE:-work-rotation.keystore}"; KSPASS="${KEYSTORE_PASS:-workrotation}"
APP=app/src/main
OUT=build; rm -rf "$OUT" "$APP/assets"; mkdir -p "$OUT/res" "$OUT/classes" "$OUT/dex" "$OUT/gen" "$APP/assets" ../dist
cp ../index.html "$APP/assets/index.html"          # the app is the same page as the website
"$BT/aapt2" compile --dir "$APP/res" -o "$OUT/res"
"$BT/aapt2" link -I "$JAR" --manifest "$APP/AndroidManifest.xml" -A "$APP/assets" "$OUT"/res/*.flat \
  --min-sdk-version 24 --target-sdk-version 34 --version-code "${VERSION_CODE:-1}" --version-name "${VERSION_NAME:-1.0}" \
  -o "$OUT/unsigned.apk" --java "$OUT/gen"
javac --release 8 -classpath "$JAR" -d "$OUT/classes" $(find "$APP/java" "$OUT/gen" -name '*.java') 2>&1 | grep -v 'bootstrap\|obsolete\|warning' || true
"$BT/d8" --release --lib "$JAR" --min-api 24 --output "$OUT/dex" $(find "$OUT/classes" -name '*.class')
(cd "$OUT/dex" && zip -qj ../unsigned.apk classes.dex)
"$BT/zipalign" -f -p 4 "$OUT/unsigned.apk" "$OUT/aligned.apk"
[ -f "$KS" ] || keytool -genkeypair -keystore "$KS" -storepass "$KSPASS" -keypass "$KSPASS" -alias workrotation \
  -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Work Rotation" >/dev/null 2>&1
"$BT/apksigner" sign --ks "$KS" --ks-pass "pass:$KSPASS" --ks-key-alias workrotation --out ../dist/Work-Rotation.apk "$OUT/aligned.apk"
"$BT/apksigner" verify ../dist/Work-Rotation.apk
rm -rf "$OUT"
echo "Built dist/Work-Rotation.apk ($(du -k ../dist/Work-Rotation.apk | cut -f1) KB)"
