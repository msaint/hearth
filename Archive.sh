#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
if [[ "$(uname -s)" != Darwin ]]; then echo "Run on a Mac with Xcode."; exit 1; fi
team="${1:-}"
if [[ ! "$team" =~ ^[A-Z0-9]{10}$ ]]; then echo "Supply your 10-character paid team ID as the first argument."; exit 1; fi
xcrun --sdk appletvos --show-sdk-version
archive="$HOME/Library/Developer/Xcode/Archives/$(date +%F)/Hearth-$(date +%H%M%S).xcarchive"
mkdir -p "$(dirname "$archive")"
xcodebuild -project Hearth.xcodeproj -scheme Hearth -configuration Release -destination 'generic/platform=tvOS' -allowProvisioningUpdates -archivePath "$archive" DEVELOPMENT_TEAM="$team" archive
app="$archive/Products/Applications/Hearth.app"
cmp Hearth.mp4 "$app/Hearth.mp4"
cmp Crackle.wav "$app/Crackle.wav"
test -s "$app/Assets.car"
codesign --verify --strict "$app"
open -a Xcode "$archive"
echo "In Organizer, choose Distribute App then TestFlight Internal Only."
