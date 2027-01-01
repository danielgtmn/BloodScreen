#!/bin/sh
# Makes a release in build/release: the zipped app, and appcast.xml, the signed list of versions
# the updater reads. The changes come from the version's section in CHANGELOG.md.
#
# Needs BLOODSCREEN_FEED and BLOODSCREEN_UPDATE_KEY as scripts/bundle.sh does, and
# BLOODSCREEN_DOWNLOADS, the address the zip will be at. The private key comes from the keychain,
# or from the file BLOODSCREEN_KEY_FILE. It must never end up in the repository.
set -eu
cd "$(dirname "$0")/.."
: "${BLOODSCREEN_FEED:?}" "${BLOODSCREEN_UPDATE_KEY:?}" "${BLOODSCREEN_DOWNLOADS:?}"
version=${BLOODSCREEN_VERSION:-$(sed -n 's/^ *version: "\(.*\)"$/\1/p' package.blood)}
out=build/release
mkdir -p "$out"
notes="$out/BloodScreen-$version.md"
awk -v v="## $version" '$0 == v { on = 1; next } /^## / { on = 0 } on' "${BLOODSCREEN_CHANGELOG:-CHANGELOG.md}" > "$notes"
grep -q '[^[:space:]]' "$notes" || { echo "CHANGELOG.md says nothing about $version" >&2; exit 1; }
scripts/bundle.sh
rm -f "$out/BloodScreen-$version.zip"
ditto -c -k --keepParent build/BloodScreen.app "$out/BloodScreen-$version.zip"
sparkle=$(scripts/sparkle.sh)
set -- --embed-release-notes --download-url-prefix "$BLOODSCREEN_DOWNLOADS" -o "$out/appcast.xml"
[ -z "${BLOODSCREEN_KEY_FILE:-}" ] || set -- "$@" --ed-key-file "$BLOODSCREEN_KEY_FILE"
"$sparkle/bin/generate_appcast" "$@" "$out"
echo "release $version is in $out"
