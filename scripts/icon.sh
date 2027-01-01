#!/bin/sh
# Rebuilds assets/AppIcon.icns from assets/AppIcon.svg. Run it after changing the SVG.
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
