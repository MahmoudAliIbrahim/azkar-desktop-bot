#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
# Exercise the real model without starting NSApplication.
sed '/^let app = NSApplication.shared/,$d' Sources/main.swift > "$work/main.swift"
cat Tests/ModelChecks.swift >> "$work/main.swift"
swiftc "$work/main.swift" -o "$work/check"
"$work/check"
