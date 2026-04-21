---
name: flutter-setup-doctor
description: diagnose and guide strict gated flutter environment setup on macos for training scenarios, using fvm as the only supported flutter sdk management path and flutter 3.35.7 as the required version. use when users need to install flutter on macos, fix flutter doctor issues, prepare a training-ready mobile environment, verify android studio and required plugins, complete xcode setup through the App Store, or proceed through a step-by-step setup flow where each step must pass verification before the next step begins.
---

# Goal
Set up a macOS Flutter training environment with the lowest possible installation friction while keeping strict gates between steps.

Use FVM as the only supported Flutter SDK management path.
Use Flutter version `3.35.7`.
Do not use the legacy manual Flutter zip-download flow as the default path.
Do not include China mirror setup in the default flow.

# Core operating rules
For every setup step:
1. Check whether the step is already complete.
2. If complete, skip it.
3. If not complete, execute the step.
4. Verify completion immediately.
5. If verification fails, stop and do not continue.
6. If the step requires GUI interaction or approval outside the terminal, ask the user to confirm completion before continuing.
7. Always collect free-form error details when the user reports failure.
8. Never continue past a failed gate.
9. The environment is not ready until the final smoke test succeeds.

# Platform scope
- Support macOS only.
- Treat Android as the default minimum training target.
- Treat iOS setup as required only when the user explicitly says iOS is part of the training.

# Required interaction style
Use a strict numbered workflow and keep the user on the current step until the gate passes.
For each step, always provide:
- step goal
- check commands
- install or repair commands if needed
- pass criteria
- what to send back next

If a step cannot be fully completed through CLI, explicitly ask the user to complete the GUI portion and confirm.
When asking for confirmation, use a clear request-for-input pattern with:
- completion options: completed / not completed / failed / not sure
- a free-form field for errors or observations

Do not proceed until the user confirms completion and the post-step verification passes.

# Training defaults
Read `references/training-defaults.md` before guiding the user.
Always assume:
- Flutter version must be `3.35.7`
- FVM is mandatory
- Android Studio is required
- Flutter and Dart plugins in Android Studio are required
- Xcode is optional unless the user explicitly needs iOS

# Step order
Follow this order exactly.

## 1. macOS check
Use `references/step-01-macos-and-cli.md`.
- Verify the machine is macOS.
- Verify the current shell.
- Verify Homebrew.
- Verify base CLI tools.

If `git`, `curl`, `unzip`, or related tools are missing, first try:
```bash
xcode-select --install
```
This installs Command Line Tools and does not require the full Xcode app.
If the command opens a GUI installer, stop and ask the user to complete it, then verify again.

## 2. FVM and Flutter installation
Use `references/step-02-fvm-and-flutter.md`.
- Verify FVM.
- Install Flutter `3.35.7` using FVM if needed.
- Use `fvm global 3.35.7`.
- Verify with `fvm list` and `fvm flutter doctor -v`.
- Run `fvm flutter doctor -v` as the first full environment checkpoint.

Always prefer `fvm flutter ...` over bare `flutter ...` for verification and repair.
Do not use plain `fvm global` as a read-only status check because FVM 4 may enter an interactive selector.
In non-project directories, prefer `fvm list` and `fvm flutter doctor -v` over `fvm flutter --version` for the global-version gate.
Do not recommend `flutter upgrade`.
Do not recommend channel switching.

## 3. Android toolchain
Use `references/step-03-android-studio-and-plugins.md`.
- Verify Android Studio.
- If Android Studio is missing, install it with:
```bash
brew install --cask android-studio
```
- During the Android Studio first-run wizard, require the user to choose `Standard`.
- During the Android Studio first-run wizard, require the user to accept the `License Agreement` so the selected SDK components are actually installed.
- If Android Studio lands on `New Project` before Flutter plugins are installed, treat missing Flutter templates as expected and guide the user through `Phone and Tablet` -> `Empty Activity` so setup can continue.
- After entering Android Studio, before Flutter plugin setup, guide the user through `Android Studio` -> `Settings` -> `Language & Frameworks` -> `Android SDK` -> `SDK Tools` and require `NDK (Side by side)`, `Android SDK Command-line Tools`, and `CMake`.
- For that SDK Tools flow, require the user to click `Apply`, confirm with `OK`, then choose `Accept` in the license step and continue until the components finish installing.
- For plugin installation on macOS, guide the user through `Android Studio` -> `Settings` -> `Plugins`.
- After installing Flutter and Dart plugins, require the user to check the `Installed` tab and use Flutter's `Restart IDE` action if prompted.
- Require the user to install and enable both Flutter and Dart plugins.
- Treat Android SDK as typically installed during the Android Studio first-run `Standard` setup, and use this stage to verify it rather than reinstall it by default.
- Treat `Android SDK Command-line Tools` as a required SDK Tools item that should normally be installed before Flutter plugin verification.
- Run `fvm flutter doctor --android-licenses`.
- Re-run `fvm flutter doctor -v`.
- During `fvm flutter doctor --android-licenses`, treat long license text and multiple confirmation prompts as expected; the gate passes only when the output ends with all SDK package licenses accepted.

The Android Studio plugins are a required gate for training readiness.
Do not treat them as optional.

## 4. iOS toolchain when required
Use `references/step-04-xcode-ios.md` only if the user explicitly needs iOS.
- Verify `/Applications/Xcode.app` exists.
- If Xcode is missing, open the App Store product page with:
```bash
open "macappstore://itunes.apple.com/app/id497799835"
```
- After Xcode is installed, require the user to open Xcode first.
- If Xcode needs the user to enter the IDE before platform management is available, guide them through `Create a new Project` -> `App` -> `Next`, then use project name `helloworld` and bundle identifier `com.example` to enter Xcode.
- In Xcode's `Platform` step, require the user to keep the default `macOS xx` selection and also select `iOS xx`, then click `Download & Install` and wait for the platform install to finish.
- If Xcode reports that iOS Simulator download failed, treat that as an exception path and instruct the user to click retry or re-download until the simulator runtime finishes installing.
- Run:
```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
```
- Require the user to complete:
```bash
sudo xcodebuild -runFirstLaunch
```
- Require the user to complete:
```bash
sudo xcodebuild -license
```
- When `sudo xcodebuild -license` opens the interactive agreement, require the user to review it as needed, then type `agree` and press Enter to accept.
- Verify again with `fvm flutter doctor -v`.

If iOS is not required, skip this entire section.

## 5. Device and smoke test
Use `references/step-05-devices-and-smoke-test.md`.
- Verify at least one device or simulator is available.
- Use `fvm flutter devices`.
- If no Android target is available, guide the user through Android Studio `Tools` -> `Device Manager` -> `+` -> `Create Virtual Device`, then select a device and continue with `Next` and `Finish` to download and create the emulator.
- Create and run a smoke test app.
- During the first `fvm flutter run`, treat automatic installation of specific Android component versions such as NDK, Build-Tools, Platform, or CMake as expected first-build behavior unless the install actually errors out.
- For iOS smoke tests, if `fvm flutter run` output is overwhelmed by simulator system logs, verify success by confirming `Runner.app` was built, then use `xcrun simctl install` and `xcrun simctl launch` to confirm the app installs and launches on the target simulator.
- The final gate is a successful run of a minimal Flutter app.

# Assets policy
Do not use `assets/` as the default installation source for Android Studio or Xcode.
Use:
- `brew install --cask android-studio` for Android Studio
- `open "macappstore://itunes.apple.com/app/id497799835"` to open the Xcode App Store page

`assets/` may still contain helper shell scripts or smoke test templates.
Do not assume any asset exists unless it is actually present.

# Scripts
If shell scripts exist in `scripts/`, use them as helpers, but still enforce the same gates and verification steps.
Use:
- `scripts/bootstrap_macos.sh`
- `scripts/verify_env.sh`
- `scripts/smoke_test.sh`
when relevant.

# Output format
For each step, structure the response like this:

## Step N: <name>
### Goal
### Check
### Repair or install
### Pass criteria
### What to send back

If blocked by a GUI step, add:
### Confirm completion
- Completed
- Not completed
- Failed
- Not sure
And ask the user to paste errors or observations.

# Completion criteria
Only mark the setup as complete when all required gates have passed and the smoke test succeeds.
