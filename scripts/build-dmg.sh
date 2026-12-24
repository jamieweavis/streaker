#!/usr/bin/env bash
# Package a signed Streaker.app as Streaker-<version>-macos-universal.dmg and print its path.
#
# Usage: scripts/build-dmg.sh <app> <output-dir>
set -euo pipefail

app="$1"
out_dir="$2"
version="$(/usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" "$app/Contents/Info.plist")"

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

ditto "$app" "$work/Streaker.app"
ln -s /Applications "$work/Applications"

mkdir -p "$out_dir"
dmg="$out_dir/Streaker-$version-macos-universal.dmg"
hdiutil create -volname Streaker -srcfolder "$work" -format UDZO -ov "$dmg" >&2
echo "$dmg"
