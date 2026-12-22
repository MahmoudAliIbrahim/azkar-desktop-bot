#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"
app="Azkar.app"
mkdir -p "$app/Contents/MacOS"
cp Info.plist "$app/Contents/Info.plist"
swiftc Sources/main.swift -o "$app/Contents/MacOS/Azkar" -framework AppKit -framework SwiftUI
codesign --force --sign - "$app"
echo "Built $PWD/$app"
