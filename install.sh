#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"
target="${AZKAR_INSTALL_DIR:-$HOME/Applications}"
app="$target/Azkar.app"
binary=Azkar.app/Contents/MacOS/Azkar

if [[ ! -x "$binary" || Sources/main.swift -nt "$binary" || Info.plist -nt "$binary" ]]; then
    bash build.sh
fi
codesign --verify --strict Azkar.app
mkdir -p "$target"
if [[ -L "$app" || -e "$app" ]]; then
    identifier=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$app/Contents/Info.plist" 2>/dev/null || true)
    if [[ -L "$app" || "$app" -ef Azkar.app || "$identifier" != local.azkar.desktop ]]; then
        echo "Cannot safely replace $app" >&2
        exit 1
    fi
fi

stage=$(mktemp -d "$target/.azkar-install.XXXXXX")
trap 'if [[ ! -e "$stage/previous.app" ]]; then rm -rf "$stage"; fi' EXIT
ditto Azkar.app "$stage/Azkar.app"
codesign --verify --strict "$stage/Azkar.app"

# Stop only Azkar app bundles belonging to this user, including development builds.
pids=$(pgrep -u "$UID" -f '^/.*/Azkar[.]app/Contents/MacOS/Azkar([[:space:]]|$)') || {
    status=$?
    if [[ $status != 1 ]]; then
        echo "Could not check for running Azkar instances." >&2
        exit "$status"
    fi
}
for pid in $pids; do
    kill -TERM "$pid" 2>/dev/null || true
    for ((attempt=0; attempt<50; attempt++)); do
        kill -0 "$pid" 2>/dev/null || break
        sleep 0.1
    done
    if kill -0 "$pid" 2>/dev/null; then
        echo "Azkar is still running. Quit it and retry." >&2
        exit 1
    fi
done

if [[ -e "$app" ]]; then
    mv "$app" "$stage/previous.app"
fi
if ! mv "$stage/Azkar.app" "$app"; then
    if [[ -e "$stage/previous.app" ]]; then
        mv "$stage/previous.app" "$app"
    fi
    exit 1
fi
rm -rf "$stage/previous.app"
echo "Installed $app"
open "$app"
