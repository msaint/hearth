# Hearth · Internal TestFlight

Use Xcode 26 or later with the tvOS platform installed. No Apple TV pairing is needed for this distribution method.

1. Open Hearth.xcodeproj and choose your paid team under the Hearth target → Signing & Capabilities. Keep automatic signing enabled. The original project uses com.stRaymond.HearthTV26. For a separate app, use your own bundle ID and SKU.
2. Select the Hearth scheme and Any tvOS Device (arm64). Choose Product → Archive. Alternatively run bash Archive.sh from the project folder in Terminal with your team ID as its first argument.
3. In Organizer choose Distribute App → TestFlight Internal Only. Sign in with your paid developer account if prompted. If Xcode asks to create an app, use the matching bundle ID, tvOS, English (U.S.), a unique name and SKU HearthTV26. The Home Screen name remains Hearth.
4. After processing, open App Store Connect → Apps → your app → TestFlight. Under Internal Testing create a private group, add the build and select only your own account. Enable automatic distribution for that group if desired. No public link or external review is needed.
5. Install TestFlight on your Apple TV. Follow the invitation using your tester account. If the invitation gives a code, select Redeem in TestFlight on the TV and enter it.

Test two complete loops, play/pause, leaving the app and resuming. Listen for the separate fire track across the video loop and confirm both pause together. Each build expires after 90 days. Upload a fresh build with a higher build number before that date.

Apple reference
https://developer.apple.com/help/app-store-connect/test-a-beta-version/add-internal-testers/
