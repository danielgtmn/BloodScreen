#!/bin/sh
# Builds build/BloodScreen.app, signed for this Mac only. With a development certificate macOS
# recognises the next build as the same app and keeps its permissions; without one, or with
# BLOODSCREEN_SIGN=-, they have to be given again after every build.
set -eu
cd "$(dirname "$0")/.."
app=build/BloodScreen.app
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp assets/AppIcon.icns assets/MenuIcon.svg "$app/Contents/Resources/"
blood build bloodscreen.main -o "$app/Contents/MacOS/BloodScreen"
cat > "$app/Contents/Info.plist" <<'P'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleIdentifier</key><string>org.bloodscreen.BloodScreen</string>
<key>CFBundleName</key><string>BloodScreen</string>
<key>CFBundleExecutable</key><string>BloodScreen</string>
<key>CFBundleIconFile</key><string>AppIcon</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>1.0.0</string>
<key>CFBundleVersion</key><string>1</string>
<key>LSMinimumSystemVersion</key><string>15.0</string>
<key>LSUIElement</key><true/>
</dict></plist>
P
sign=${BLOODSCREEN_SIGN:-$(security find-identity -v -p codesigning | awk '/Apple Development/ { print $2; exit }')}
codesign --force --sign "${sign:--}" "$app"
echo "built $app"
