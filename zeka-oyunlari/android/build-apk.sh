#!/bin/sh
# Ubuntu: sudo apt install aapt apksigner android-sdk-platform-23 dalvik-exchange zipalign default-jdk
set -e
cd "$(dirname "$0")"
P=/usr/lib/android-sdk/platforms/android-23/android.jar
rm -rf gen obj out assets && mkdir -p gen obj out assets
cp ../index.html ../firebase-config.js ../manifest.webmanifest ../icon-192.png ../icon-512.png assets/
aapt package -f -m -J gen -M AndroidManifest.xml -S res -I $P
javac --release 8 -classpath $P -d obj gen/tr/inegol/zekaoyunlari/R.java src/tr/inegol/zekaoyunlari/MainActivity.java
dalvik-exchange --dex --output=out/classes.dex obj
aapt package -f -M AndroidManifest.xml -S res -A assets -I $P -F out/unsigned.apk
(cd out && aapt add unsigned.apk classes.dex && zipalign -f 4 unsigned.apk aligned.apk)
apksigner sign --ks "${KEYSTORE:-zeka.jks}" --out ../Inegol-Zeka-Oyunlari.apk out/aligned.apk
echo "APK hazır: ../Inegol-Zeka-Oyunlari.apk"
