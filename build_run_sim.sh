#!/usr/bin/env bash
set -euo pipefail
SCHEME=CourtlyDemo
BUNDLE_ID=com.courtly.CourtlyDemo.v10
DEST='platform=iOS Simulator,name=iPhone 15'
if ! command -v xcodegen >/dev/null 2>&1; then brew install xcodegen; fi
xcodegen generate
xcodebuild -scheme "$SCHEME" -destination "$DEST" -configuration Debug -derivedDataPath build clean build
APP_PATH=$(find build/Build/Products/Debug-iphonesimulator -maxdepth 1 -name 'CourtlyDemo.app' | head -n 1)
echo "APP_PATH=$APP_PATH"
if [ -z "$APP_PATH" ]; then echo '❌ No .app built'; exit 1; fi
EXEC=$(defaults read "$APP_PATH/Info" CFBundleExecutable 2>/dev/null || echo CourtlyDemo)
echo "EXEC=$EXEC"
if [ ! -f "$APP_PATH/$EXEC" ]; then
  echo '❌ Executable missing:' "$APP_PATH/$EXEC"
  echo 'Contents of .app:'
  ls -la "$APP_PATH"
  plutil -p "$APP_PATH/Info.plist" | head -n 60
  exit 2
fi
UDID=$(xcrun simctl list devices | awk -F '[() ]+' '/iPhone 15 \(.*Booted\)/{print $(NF-1)}' | head -n1)
if [ -z "$UDID" ]; then
  xcrun simctl boot "iPhone 15" || true
  UDID=$(xcrun simctl list devices | awk -F '[() ]+' '/iPhone 15 \(.*Booted\)/{print $(NF-1)}' | head -n1)
fi
xcrun simctl uninstall "$UDID" "$BUNDLE_ID" || true
xcrun simctl install "$UDID" "$APP_PATH"
xcrun simctl launch "$UDID" "$BUNDLE_ID" || true
