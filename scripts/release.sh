#!/bin/sh
# Makes a release in build/release: BloodScreen.dmg to install from, the zipped app for the updater,
# and appcast.xml, the signed list of versions it reads. The changes come from the version's section in CHANGELOG.md.
#
# Needs BLOODSCREEN_FEED and BLOODSCREEN_UPDATE_KEY as scripts/bundle.sh does, and
# BLOODSCREEN_DOWNLOADS, the address the zip will be at. The private key comes from the keychain,
# or from the file BLOODSCREEN_KEY_FILE. It must never end up in the repository.
#
# With BLOODSCREEN_NOTARY_KEY, _KEY_ID and _ISSUER, an App Store Connect key, Apple notarises the
# app. GitHub runs this for every version tag, see .github/workflows/release.yml.
set -eu
cd "$(dirname "$0")/.."
: "${BLOODSCREEN_FEED:?}" "${BLOODSCREEN_UPDATE_KEY:?}" "${BLOODSCREEN_DOWNLOADS:?}"
version=${BLOODSCREEN_VERSION:-$(sed -n 's/^ *version: "\(.*\)"$/\1/p' package.blood)}
out=build/release
mkdir -p "$out"
notes="$out/BloodScreen-$version.md"
awk -v v="## $version" '$0 == v { on = 1; next } /^## / { on = 0 } on' "${BLOODSCREEN_CHANGELOG:-CHANGELOG.md}" > "$notes"
grep -q '[^[:space:]]' "$notes" || { echo "CHANGELOG.md says nothing about $version" >&2; exit 1; }
# Has Apple check a file, and shows what Apple says if it refuses.
notarise() {
    xcrun notarytool submit "$1" --wait --timeout 30m --key "$BLOODSCREEN_NOTARY_KEY" \
        --key-id "${BLOODSCREEN_NOTARY_KEY_ID:?}" --issuer "${BLOODSCREEN_NOTARY_ISSUER:?}" | tee build/notarize.log
    grep -q 'status: Accepted' build/notarize.log || {
        id=$(sed -n 's/^ *id: //p' build/notarize.log | head -1)
        xcrun notarytool log "$id" --key "$BLOODSCREEN_NOTARY_KEY" --key-id "$BLOODSCREEN_NOTARY_KEY_ID" --issuer "$BLOODSCREEN_NOTARY_ISSUER"
        exit 1
    }
}
scripts/bundle.sh
if [ -n "${BLOODSCREEN_NOTARY_KEY:-}" ]; then
    # The ticket is attached so that the app opens without a connection too.
    ditto -c -k --keepParent build/BloodScreen.app build/notarize.zip
    notarise build/notarize.zip
    xcrun stapler staple build/BloodScreen.app
    spctl --assess --type execute --verbose build/BloodScreen.app
fi
# Not beside the zips while the list is made, which would take it for another version.
rm -f "$out/BloodScreen.dmg"
rm -f "$out/BloodScreen-$version.zip"
ditto -c -k --keepParent build/BloodScreen.app "$out/BloodScreen-$version.zip"
sparkle=$(scripts/sparkle.sh)
# Only the newest version is listed: the others are not part of this release.
set -- --maximum-versions 1 --embed-release-notes --download-url-prefix "$BLOODSCREEN_DOWNLOADS" -o "$out/appcast.xml"
[ -z "${BLOODSCREEN_KEY_FILE:-}" ] || set -- "$@" --ed-key-file "$BLOODSCREEN_KEY_FILE"
"$sparkle/bin/generate_appcast" "$@" "$out"
scripts/installer.sh
if [ -n "${BLOODSCREEN_NOTARY_KEY:-}" ]; then
    notarise build/BloodScreen.dmg
    xcrun stapler staple build/BloodScreen.dmg
    spctl --assess --type open --context context:primary-signature --verbose build/BloodScreen.dmg
fi
mv build/BloodScreen.dmg "$out/BloodScreen.dmg"
echo "release $version is in $out"
