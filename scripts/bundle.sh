#!/bin/sh
# Builds build/BloodScreen.app. With a development certificate macOS recognises the next build as
# the same app and keeps its permissions; without one, or with BLOODSCREEN_SIGN=-, they have to be
# given again after every build.
#
# The updater is only built in when BLOODSCREEN_FEED (where the list of versions is) and
# BLOODSCREEN_UPDATE_KEY (the public key updates are signed with) are set. BLOODSCREEN_VERSION and
# BLOODSCREEN_ID stand in for the version and identifier, to try an update out.
set -eu
cd "$(dirname "$0")/.."
app=build/BloodScreen.app
version=${BLOODSCREEN_VERSION:-$(sed -n 's/^ *version: "\(.*\)"$/\1/p' package.blood)}
feed=${BLOODSCREEN_FEED:-}
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
rm -rf "$app/Contents/Frameworks" "$app/Contents/Resources/Sparkle-LICENSE.txt"
cp assets/AppIcon.icns assets/MenuIcon.svg assets/MenuIconAwake.svg assets/Assets.car "$app/Contents/Resources/"
blood build bloodscreen.main -o "$app/Contents/MacOS/BloodScreen"
cat > "$app/Contents/Info.plist" <<P
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleIdentifier</key><string>${BLOODSCREEN_ID:-org.bloodscreen.BloodScreen}</string>
<key>CFBundleName</key><string>BloodScreen</string>
<key>CFBundleExecutable</key><string>BloodScreen</string>
<key>CFBundleIconFile</key><string>AppIcon</string>
<key>NSAccentColorName</key><string>AccentColor</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>$version</string>
<key>CFBundleVersion</key><string>$version</string>
<key>LSMinimumSystemVersion</key><string>15.0</string>
<key>LSUIElement</key><true/>
</dict></plist>
P
sign=${BLOODSCREEN_SIGN:-$(security find-identity -v -p codesigning | awk '/Apple Development/ { print $2; exit }')}
sign=${sign:--}
# Apple only notarises apps with the hardened runtime and a timestamp from its server.
harden=
[ "$sign" = - ] || harden="--options runtime"
case "$sign" in "Developer ID"*) harden="$harden --timestamp" ;; esac
if [ -n "$feed" ]; then
    plist="$app/Contents/Info.plist"
    plutil -insert SUFeedURL -string "$feed" "$plist"
    plutil -insert SUPublicEDKey -string "${BLOODSCREEN_UPDATE_KEY:?the public key for updates is missing}" "$plist"
    # The list of versions has to be signed too, and an update is checked before it is unpacked.
    plutil -insert SURequireSignedFeed -bool true "$plist"
    plutil -insert SUVerifyUpdateBeforeExtraction -bool true "$plist"
    case "$feed" in
        # Only for trying updates out on this Mac.
        http://localhost*|http://127.0.0.1*) plutil -insert NSAppTransportSecurity -json '{"NSAllowsLocalNetworking":true}' "$plist" ;;
        https://*) ;;
        *) echo "the feed has to use https" >&2; exit 1 ;;
    esac
    sparkle=$(scripts/sparkle.sh)
    mkdir -p "$app/Contents/Frameworks"
    ditto "$sparkle/Sparkle.framework" "$app/Contents/Frameworks/Sparkle.framework"
    cp "$sparkle/LICENSE" "$app/Contents/Resources/Sparkle-LICENSE.txt"
    inner="$app/Contents/Frameworks/Sparkle.framework/Versions/B"
    for part in "$inner"/XPCServices/*.xpc "$inner/Autoupdate" "$inner/Updater.app" "$app/Contents/Frameworks/Sparkle.framework"; do
        # shellcheck disable=SC2086  # several options or none
        codesign --force $harden --preserve-metadata=entitlements --sign "$sign" "$part"
    done
fi
# shellcheck disable=SC2086
codesign --force $harden --sign "$sign" "$app"
echo "built $app $version"
