# File2DyLib

A GitHub Actions based iOS build starter. It builds an **unsigned IPA** from an iOS app project committed to this repository. It does not sign, install, inject, or modify third-party apps.

## Use from iPhone

1. Add your own iOS app source project to this repository. Include an `.xcodeproj` or `.xcworkspace`.
2. Open **Actions → Build unsigned IPA → Run workflow**.
3. Enter the Xcode scheme used by your project (or leave it blank to use the first shared scheme).
4. When the run finishes, open its summary and download the `unsigned-ipa` artifact.

## What this starter supports

- Swift / Objective-C iOS app projects built with Xcode.
- GitHub-hosted macOS runners.
- Unsigned `.ipa` artifact output for later signing with a legitimate developer workflow.

## Limitations

- This is not a browser-based Xcode compiler; GitHub Actions performs the build in the cloud.
- The output is unsigned and will not install until signed for a device.
- This starter intentionally does not build game cheats, inject code into third-party apps, or bypass app protections.
- A standalone tweak/dylib build pipeline is not included.
