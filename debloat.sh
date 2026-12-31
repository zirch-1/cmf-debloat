#!/usr/bin/env bash
# Remove selected apps for the current user (no root needed).
# Read the list before running. Lines starting with # are skipped.

PACKAGES=(
  com.vilykke.lockscreen                   # Lock Glimpse (lock screen ads)
  com.aura.oobe.solutions                  # app recommendation installer
  com.google.android.apps.bard             # Gemini
  com.google.android.apps.chromecast.app   # Google Home
  com.google.android.apps.subscriptions.red # Google One
  com.google.android.apps.wellbeing        # Digital Wellbeing
  com.nothing.games                        # Nothing Games
  com.nothing.userguide                    # User Guide

  # Optional: remove the leading # only if you want these gone.
  # com.google.android.apps.maps           # Maps (install another maps app first)
  # com.google.android.apps.photos         # Photos (back up and install a gallery first)
  # com.google.android.inputmethod.latin   # Gboard (set up another keyboard first)
  # com.google.android.marvin.talkback     # TalkBack screen reader (accessibility)
)

adb get-state >/dev/null 2>&1 || { echo "No authorised device. Check 'adb devices'."; exit 1; }

read -rp "Remove ${#PACKAGES[@]} apps? [y/N] " answer
[[ $answer == [yY] ]] || exit 0

for p in "${PACKAGES[@]}"; do
  echo "== $p"
  adb shell pm uninstall --user 0 "$p" </dev/null
done

echo "Done. Restart your phone."
