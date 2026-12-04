#!/bin/zsh
set -euo pipefail
cd "$(dirname "$0")/.."
version=$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' dist/Grrab.app/Contents/Info.plist)
package="Grrab-$version"
out="$PWD/release/$package"
mkdir -p "$out/Source" "$PWD/.build/dmg-stage"
# Explicit allowlist: never copy preferences, development caches or local history.
for entry in Sources Tests scripts assets docs Package.swift README.md LICENSE .gitignore; do
    ditto --norsrc --noextattr "$entry" "$out/Source/$entry"
done
ditto --norsrc --noextattr dist/Grrab.app "$out/Grrab.app"
cp README.md "$out/README.md"
cp LICENSE "$out/LICENSE"
COPYFILE_DISABLE=1 ditto -c -k --norsrc --noextattr --keepParent "$out" "$PWD/release/$package.zip"
stage="$PWD/.build/dmg-stage/$package"
mkdir -p "$stage"
ditto --norsrc --noextattr dist/Grrab.app "$stage/Grrab.app"
ln -sfn /Applications "$stage/Applications"
hdiutil makehybrid -ov -hfs -hfs-volume-name "$package" -o "$PWD/.build/$package-hybrid.dmg" "$stage"
hdiutil convert "$PWD/.build/$package-hybrid.dmg" -format UDZO -o "$PWD/release/$package.dmg" -ov
hdiutil verify "$PWD/release/$package.dmg"
(cd release && shasum -a 256 "$package.dmg" "$package.zip" > "$package-SHA256SUMS.txt")
print "Packaged release/$package.dmg and release/$package.zip"
