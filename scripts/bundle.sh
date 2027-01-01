#!/bin/sh
# Builds build/BloodScreen.app, signed for this Mac only.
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
<key>CFBundleShortVersionString</key><string>0.1.0</string>
<key>CFBundleVersion</key><string>1</string>
<key>LSMinimumSystemVersion</key><string>15.0</string>
<key>LSUIElement</key><true/>
</dict></plist>
P
codesign --force --sign - "$app"
echo "built $app"
