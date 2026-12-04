#!/bin/zsh
set -euo pipefail
cd "$(dirname "$0")/.."
export CLANG_MODULE_CACHE_PATH="$PWD/.build/clang-cache"
mkdir -p .build
swiftc -O -module-name Grab -target "$(uname -m)-apple-macos14.0" -module-cache-path "$PWD/.build/modules" Sources/Grab/*.swift -o .build/Grab
app="$PWD/dist/Grrab.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp .build/Grab "$app/Contents/MacOS/Grab"
/usr/bin/python3 - "$app/Contents/Info.plist" <<'PY'
import plistlib,sys
p = {'CFBundleIdentifier':'com.morphine.grab','CFBundleName':'Grrab','CFBundleDisplayName':'Grrab','CFBundleExecutable':'Grab','CFBundlePackageType':'APPL','CFBundleInfoDictionaryVersion':'6.0','CFBundleShortVersionString':'0.5.0','CFBundleVersion':'8','LSMinimumSystemVersion':'14.0','LSUIElement':True,'NSHighResolutionCapable':True,'NSPrincipalClass':'NSApplication','CFBundleIconFile':'AppIcon','LSApplicationCategoryType':'public.app-category.productivity','NSScreenCaptureUsageDescription':'Grrab recognizes text on the display you select. Screen images stay in memory and are not saved or uploaded.'}
with open(sys.argv[1],'wb') as f: plistlib.dump(p,f)
PY
swift scripts/make-icon.swift "$app/Contents/Resources"
codesign --force --sign - "$app"
codesign --verify --deep --strict "$app"
"$app/Contents/MacOS/Grab" --self-test
print "Built: $app"
