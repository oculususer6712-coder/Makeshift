# Gorilla Shift VR

A VR office game built with Godot 4. Finish your shift before the boss arrives.

## How to build the APK

1. Create a new GitHub repository.
2. Copy all files from this folder into the repo and push.
3. GitHub Actions will build the APK automatically (see .github/workflows/build-apk.yml).
4. Download the APK from the Actions tab (artifact: gorilla-shift-apk).
5. Upload the APK to itch.io.

## Play in editor
Open project.godot in Godot 4.3+ and run. For VR, enable OpenXR in Project Settings.

## Notes
- Gorilla Tag style arm movement is a simplified version. Full arm-based locomotion needs additional physics work.
- The boss appears when 15 seconds remain.