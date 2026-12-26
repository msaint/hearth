# Hearth for Apple TV

Hearth opens straight into a full-screen fireplace. A muted video and a 54-second stereo wood-fire track loop independently. Press Play/Pause on the Siri Remote to pause both or resume. Back leaves the app. Playback works offline.

## Run locally

Use a Mac with Xcode and the tvOS SDK. The app targets tvOS 16 or later.

1. Clone this repository and add a local movie. The public repository includes the sound and artwork. Bring your own compatible 16:9 video, such as a 4K HEVC MP4. The setup script copies it to the project root as `Hearth.mp4` and leaves an existing file untouched.
2. Open the project and choose the Hearth scheme. Select an Apple TV simulator or a paired Apple TV. For hardware, select your team under Signing & Capabilities. Use your own unique bundle identifier for an independent build.
3. Press Command-R. Check playback for two minutes, pause and resume twice, then return to the Home Screen and reopen the app. Listen for audio continuing in the background or more than one track on resume.

```sh
git clone https://github.com/msaint/hearth.git
cd hearth
./Setup.sh "/path/to/your/fireplace.mp4"
open Hearth.xcodeproj
```

## Build 8

The original private build uses a 17-second 4K loop adapted from [BFCMUSIC’s fireplace clip](https://pixabay.com/videos/fireplace-fire-flame-wood-log-239515/). That edit is excluded from Git. Keep a local backup of the movie. The soundtrack in `Crackle.wav` is a stereo mix of two generated fire effects at 48 kHz.

To verify the original pair of media files, run `shasum -a 256 -c Media.sha256`. A different movie will have a different checksum. See [internal TestFlight instructions](TESTFLIGHT.md) for archiving and testing. Use footage you have permission to distribute.
