#!/usr/bin/env bash

if ! adb devices | grep -E '\bdevice\b'; then

  echo "Waiting until r8q is connected with 'Developer Options' and 'USB debugging' enabled. Ensure that you tap 'Authorized' when prompted!"
  echo "Developer mode is under 'Settings' > 'About Phone' > 'Build number' click tapping until Developer Options is enabled"
  sleep 5
fi

adb -d reboot sideload

while ! adb devices | grep sideload; do
  echo "Waiting until LineageOS Recovery is reached with 'ADB Sideload'. Ensure to press the 'Power' button when prompted!"
  sleep 5
done

adb -d sideload lineage-*-r8q-signed.zip

# Now enter:
# *#*#4636#*#*
# Go to `Data & Network`
