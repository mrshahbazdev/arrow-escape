#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
TOOLCHAIN="$HOME/workspace/android-build"
export JAVA_HOME="$TOOLCHAIN/jdk"
export PATH="$JAVA_HOME/bin:$PATH"
SDK="$TOOLCHAIN/sdk"
BT="$SDK/build-tools/34.0.0"
ANDROID_JAR="$SDK/platforms/android-34/android.jar"
APP="$PWD/app"
OUT="$PWD/build"
APK_OUT="$HOME/workspace/your_files/arrow-escape/Arrow-Escape.apk"
rm -rf "$OUT"
mkdir -p "$OUT/classes" "$OUT/dex" "$OUT/compiled-res"

echo "== aapt2 compile =="
"$BT/aapt2" compile --dir "$APP/res" -o "$OUT/compiled-res/res.zip"

echo "== aapt2 link =="
"$BT/aapt2" link \
  -o "$OUT/unsigned.apk" \
  -I "$ANDROID_JAR" \
  --manifest "$APP/AndroidManifest.xml" \
  -A "$APP/assets" \
  --min-sdk-version 24 \
  --target-sdk-version 34 \
  --version-code 1 \
  --version-name 1.0 \
  "$OUT/compiled-res/res.zip"

echo "== javac =="
javac -source 8 -target 8 -bootclasspath "$ANDROID_JAR" \
  -d "$OUT/classes" \
  "$APP/src/com/muhammad/arrowescape/MainActivity.java"

echo "== d8 =="
"$BT/d8" --lib "$ANDROID_JAR" --min-api 24 --output "$OUT/dex" \
  $(find "$OUT/classes" -name '*.class')

echo "== add dex =="
cd "$OUT/dex" && zip -q "$OUT/unsigned.apk" classes.dex && cd "$OLDPWD"

echo "== zipalign =="
"$BT/zipalign" -f -p 4 "$OUT/unsigned.apk" "$OUT/aligned.apk"

echo "== sign =="
mkdir -p "$(dirname "$APK_OUT")"
"$BT/apksigner" sign --ks "$TOOLCHAIN/debug.keystore" --ks-pass pass:android \
  --ks-key-alias androiddebugkey --key-pass pass:android \
  --out "$APK_OUT" \
  "$OUT/aligned.apk"

echo "== verify =="
"$BT/apksigner" verify --verbose --print-certs "$APK_OUT"
"$BT/zipalign" -c -p 4 "$APK_OUT" && echo "zipalign OK"
"$BT/aapt2" dump badging "$APK_OUT" | head -20
unzip -l "$APK_OUT"
ls -lh "$APK_OUT"
sha256sum "$APK_OUT"
