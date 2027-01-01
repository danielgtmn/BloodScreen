#!/bin/sh
# Installs the version of Blood that package.blood asks for, on GitHub's machines.
set -eu
cd "$(dirname "$0")/.."
version=$(sed -n 's/^ *toolchain: "\(.*\)"$/\1/p' package.blood)
installer=$(mktemp)
curl -fsSL "https://raw.githubusercontent.com/anomalyco/blood/v$version/tools/install/install.sh" -o "$installer"
sh "$installer" --version "$version"
[ -z "${GITHUB_PATH:-}" ] || echo "$HOME/.blood/bin" >> "$GITHUB_PATH"
