# File2DyLib

<p align="center">
  <strong>Build from your iPhone. Compile in the cloud.</strong><br>
  A compact iOS companion for preparing projects and tracking a remote Xcode build.
</p>

<p align="center">
  <img alt="Platform" src="https://img.shields.io/badge/platform-iOS-111827?style=for-the-badge&logo=apple">
  <img alt="Build" src="https://img.shields.io/badge/build-GitHub%20Actions-2088FF?style=for-the-badge&logo=githubactions">
  <img alt="Swift" src="https://img.shields.io/badge/SwiftUI-F05138?style=for-the-badge&logo=swift">
</p>

## ✨ About

**File2DyLib** is an iPhone-first companion for working with your own iOS projects. It gives the workflow a clean mobile home while GitHub Actions provides the macOS environment required by Xcode.

The app includes a polished dark interface, project-file selection, and a simple overview of the cloud build pipeline. The repository also contains a starter Xcode project and a workflow that packages a normal iOS app as an unsigned IPA.

## 📱 App features

- Native SwiftUI interface
- Dark, mobile-first layout
- Project archive and folder picker
- Build pipeline overview
- Designed for iPhone and iPad

## ☁️ Cloud build

1. Put your own Xcode project (.xcodeproj or .xcworkspace) in this repository.
2. Open **Actions → Build unsigned IPA**.
3. Tap **Run workflow**.
4. When the run completes, download the **unsigned-ipa** artifact.

The included workflow also runs when app source files change.

## ⚠️ Important

- Xcode compilation happens on a GitHub-hosted macOS runner, not locally on the iPhone.
- The generated IPA is **unsigned** and needs a valid signing method before installation.
- This starter targets ordinary iOS app projects. It does not inject code into third-party apps, bypass app protections, or build game-cheat functionality.
- The current version is a starter app: choosing a file in the interface does not upload it to GitHub automatically yet.

## 🧰 Project structure

- **File2DyLib.xcodeproj/** — native Xcode project
- **File2DyLib/File2DyLibApp.swift** — app entry point
- **File2DyLib/ContentView.swift** — SwiftUI interface
- **.github/workflows/** — cloud build automation

## License

Personal project starter. Add a license before redistributing.
