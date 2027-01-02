#!/bin/sh
# Rebuilds what the installer window looks like: assets/installer/background.tiff from the SVG
# beside it, and assets/installer/layout, the Finder's record of the window's size and where the
# icons are. Run it after changing either. It needs uv, and the results are in the repository, so
# that making an installer needs neither uv nor a Finder to click in.
set -eu
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
sips -s format png -z 420 640 assets/installer/background.svg --out "$tmp/1.png" >/dev/null
sips -s format png -z 840 1280 assets/installer/background.svg --out "$tmp/2.png" >/dev/null
sips -s dpiWidth 144 -s dpiHeight 144 "$tmp/2.png" >/dev/null
tiffutil -cathidpicheck "$tmp/1.png" "$tmp/2.png" -out assets/installer/background.tiff
mkdir -p "$tmp/BloodScreen.app"
cat > "$tmp/settings.py" <<P
files = ["$tmp/BloodScreen.app"]
symlinks = {"Applications": "/Applications"}
background = "$PWD/assets/installer/background.tiff"
window_rect = ((300, 300), (640, 424))
icon_locations = {"BloodScreen.app": (160, 176), "Applications": (480, 176), ".background.tiff": (160, 700), ".VolumeIcon.icns": (480, 700)}
icon_size = 128
text_size = 13
show_toolbar = show_sidebar = show_status_bar = show_tab_view = show_pathbar = False
P
uvx --quiet dmgbuild==1.6.7 -s "$tmp/settings.py" BloodScreen "$tmp/look.dmg" >/dev/null
mkdir "$tmp/mount"
hdiutil attach -quiet -nobrowse -readonly -mountpoint "$tmp/mount" "$tmp/look.dmg"
ls -A "$tmp/mount"
cp "$tmp/mount/.DS_Store" assets/installer/layout
hdiutil detach -quiet "$tmp/mount"
