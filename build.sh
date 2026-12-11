#!/usr/bin/env bash
# LivePhoto Unlock - Termux on-device build | Clenix/Kahraman (github.com/KahramanEdit)
set -u
export JAVA_HOME=/data/data/com.termux/files/usr/lib/jvm/java-21-openjdk
export PATH=$JAVA_HOME/bin:/data/data/com.termux/files/usr/bin:$PATH
P="$(cd "$(dirname "$0")" && pwd)"; cd "$P"
AJAR=$HOME/nm/lib/android.jar; XAPI=$HOME/CameraFpsUnlock/app/libs/api-82.jar
KS=${KS:-$HOME/clenix_new.jks}; KSPASS=${KSPASS:-clenix2026}
rm -rf classes out build_apk aligned.apk signed.apk; mkdir -p errs classes out build_apk/assets
echo "[1/6] javac"; javac --release 8 -g:none -cp "$XAPI" -d classes $(find app/src/main/java -name '*.java') 2>errs/javac.txt || { echo JAVAC-FAIL; cat errs/javac.txt; exit 1; }
echo "[2/6] d8"; d8 --min-api 26 --output out $(find classes -name '*.class') 2>errs/d8.txt || { echo D8-FAIL; cat errs/d8.txt; exit 1; }
echo "[3/6] aapt2"; aapt2 compile --dir app/src/main/res -o build_apk/res.zip 2>errs/aapt2c.txt || { echo AAPT2C-FAIL; cat errs/aapt2c.txt; exit 1; }
aapt2 link -o build_apk/base.apk -I "$AJAR" --manifest app/src/main/AndroidManifest.xml --min-sdk-version 26 --target-sdk-version 34 build_apk/res.zip 2>errs/aapt2.txt || { echo AAPT2-FAIL; cat errs/aapt2.txt; exit 1; }
echo "[4/6] dex + assets"; cp out/classes.dex build_apk/; cp app/src/main/assets/xposed_init build_apk/assets/
(cd build_apk && zip -q base.apk classes.dex assets/xposed_init)
echo "[5/6] sign"; zipalign -f 4 build_apk/base.apk aligned.apk
apksigner sign --ks "$KS" --ks-key-alias clenix --ks-pass "pass:$KSPASS" --out signed.apk aligned.apk 2>errs/sign.txt || { echo SIGN-FAIL; cat errs/sign.txt; exit 1; }
apksigner verify signed.apk && echo SIGN-OK
echo "[6/6] Download"; su --mount-master -c "cp $P/signed.apk /sdcard/Download/LivePhotoUnlock.apk && chmod 644 /sdcard/Download/LivePhotoUnlock.apk && ls -l /sdcard/Download/LivePhotoUnlock.apk"
