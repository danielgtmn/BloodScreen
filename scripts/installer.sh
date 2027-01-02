#!/bin/sh
# Makes build/BloodScreen.dmg from build/BloodScreen.app: a window to drag the app from into the
# Applications folder. What it looks like comes from scripts/installer-look.sh.
#
# Signs it if BLOODSCREEN_SIGN names a Developer ID. scripts/release.sh has Apple notarise it.
set -eu
cd "$(dirname "$0")/.."
app=build/BloodScreen.app
dmg=build/BloodScreen.dmg
[ -d "$app" ] || { echo "build the app first, with scripts/bundle.sh" >&2; exit 1; }
tmp=$(mktemp -d)
trap 'hdiutil detach -quiet "$tmp/mount" 2>/dev/null || true; rm -rf "$tmp"' EXIT
mkdir "$tmp/files" "$tmp/mount"
ditto "$app" "$tmp/files/BloodScreen.app"
ln -s /Applications "$tmp/files/Applications"
# The layout names the picture by this path and the volume by its name, so neither can change.
cp assets/installer/background.tiff "$tmp/files/.background.tiff"
cp assets/installer/layout "$tmp/files/.DS_Store"
cp assets/AppIcon.icns "$tmp/files/.VolumeIcon.icns"
hdiutil create -quiet -volname BloodScreen -fs HFS+ -format UDRW -srcfolder "$tmp/files" "$tmp/rw.dmg"
# The volume's own icon only counts with this mark on the volume itself.
hdiutil attach -quiet -nobrowse -mountpoint "$tmp/mount" "$tmp/rw.dmg"
xcrun SetFile -a C "$tmp/mount"
hdiutil detach -quiet "$tmp/mount"
rm -f "$dmg"
hdiutil convert -quiet "$tmp/rw.dmg" -format ULFO -o "$dmg"
case "${BLOODSCREEN_SIGN:-}" in "Developer ID"*) codesign --force --timestamp --sign "$BLOODSCREEN_SIGN" "$dmg" ;; esac
echo "built $dmg"
