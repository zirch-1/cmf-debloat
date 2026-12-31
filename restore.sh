#!/usr/bin/env bash
# Bring back preinstalled apps.
#   ./restore.sh                 restores everything debloat.sh can remove
#   ./restore.sh PACKAGE_NAME    restores one app

if [[ $# -gt 0 ]]; then
  PACKAGES=("$@")
else
  PACKAGES=(
    com.vilykke.lockscreen
    com.aura.oobe.solutions
    com.google.android.apps.bard
    com.google.android.apps.chromecast.app
    com.google.android.apps.subscriptions.red
    com.google.android.apps.wellbeing
    com.nothing.games
    com.nothing.userguide
    com.google.android.apps.maps
    com.google.android.apps.photos
    com.google.android.inputmethod.latin
    com.google.android.marvin.talkback
  )
fi

adb get-state >/dev/null 2>&1 || { echo "No authorised device. Check 'adb devices'."; exit 1; }

for p in "${PACKAGES[@]}"; do
  echo "== $p"
  adb shell cmd package install-existing "$p" </dev/null
done
