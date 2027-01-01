#!/bin/sh
# Fetches the pinned Sparkle into build/sparkle and refuses it if it isn't the expected file.
set -eu
cd "$(dirname "$0")/.."
version=2.11.2
sum=5bf1bedbee125ed4de7fa2499969976ba5bd8e2a5bd0c2e3a6ad8757178ac528
dir=build/sparkle-$version
[ -d "$dir" ] || {
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' EXIT
    curl -fsSL -o "$tmp/sparkle.tar.xz" "https://github.com/sparkle-project/Sparkle/releases/download/$version/Sparkle-$version.tar.xz"
    echo "$sum  $tmp/sparkle.tar.xz" | shasum -a 256 -c - >/dev/null
    mkdir -p build "$tmp/out"
    tar -xJf "$tmp/sparkle.tar.xz" -C "$tmp/out"
    mv "$tmp/out" "$dir"
}
echo "$dir"
