#!/bin/sh
# Rebuilds assets/AppIcon.icns from assets/AppIcon.svg, and assets/Assets.car from
# assets/Colors.xcassets. Run it after changing either. The second needs Xcode, which is why its
# result is in the repository: building the app doesn't.
set -eu
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
set="$tmp/AppIcon.iconset"
mkdir "$set"
for size in 16 32 128 256 512; do
    double=$((size * 2))
    sips -s format png -z $size $size assets/AppIcon.svg --out "$set/icon_${size}x${size}.png" >/dev/null
    sips -s format png -z $double $double assets/AppIcon.svg --out "$set/icon_${size}x${size}@2x.png" >/dev/null
done
iconutil -c icns "$set" -o assets/AppIcon.icns
xcrun actool assets/Colors.xcassets --compile "$tmp" --platform macosx --minimum-deployment-target 15.0 \
    --accent-color AccentColor --output-partial-info-plist "$tmp/partial.plist" >/dev/null
cp "$tmp/Assets.car" assets/Assets.car
