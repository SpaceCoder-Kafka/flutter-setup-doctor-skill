# Step 3: Android Studio, plugins, SDK, and licenses

## Goal
Prepare the Android toolchain required for training.

## 1. Verify Android Studio
Check common macOS locations:
```bash
mdfind "kMDItemCFBundleIdentifier == 'com.google.android.studio'"
ls /Applications | grep "Android Studio"
```
Pass criteria:
- Android Studio is installed and discoverable

If Android Studio is missing:
- run:
```bash
brew install --cask android-studio
```
- after install, ask the user to launch Android Studio from `Applications`
- require confirmation that Android Studio opens normally before continuing

This is a GUI step. Stop and ask for confirmation before continuing.

On first launch, ask the user to choose:
- `Standard`
- `Accept` in the `License Agreement` step

Reason:
- this installs the default Android Studio components in one pass and reduces setup friction for training
- the SDK components selected by the wizard are not actually installed unless the user accepts the license agreement

Expected components commonly included by `Standard` setup may include:
- Android Emulator
- Android SDK Build-Tools
- Android SDK Platform
- Android SDK Platform-Tools
- Sources for Android 36.1

Do not treat the first-run wizard choice as optional guidance. It is part of the required setup path.

If Android Studio opens to the `New Project` page before Flutter and Dart plugins are installed:
- tell the user this is expected
- tell the user Flutter project templates may not appear yet
- if they need to move forward from the template chooser, ask them to choose:
  - `Phone and Tablet`
  - `Empty Activity`
- then continue to the SDK Tools step instead of treating the missing Flutter template as a setup failure

## 2. Verify required Android SDK Tools before Flutter plugin setup
Before Flutter and Dart plugin installation, ask the user to open:
- Android Studio
- `Android Studio` -> `Settings`
- `Language & Frameworks`
- `Android SDK`
- `SDK Tools`

Then ask the user to:
- check `NDK (Side by side)`
- check `Android SDK Command-line Tools`
- check `CMake`
- click `Apply`
- click `OK` in the confirmation dialog
- choose `Accept` in the next `License Agreement` step
- click `Next`
- wait for installation to finish

Pass criteria:
- user confirms all three SDK Tools components finished installing
- user confirms they accepted the license agreement for the install flow

## 3. Verify Flutter and Dart plugins in Android Studio
These plugins are required gates, not optional recommendations.
Ask the user to open:
- Android Studio
- `Android Studio` -> `Settings`
- Plugins
Then verify:
- Flutter plugin is installed and enabled
- Dart plugin is installed and enabled

After installing the plugins, ask the user to:
- switch to the `Installed` tab
- confirm both `Flutter` and `Dart` appear there
- click `Restart IDE` from the Flutter plugin card if Android Studio prompts for restart

Pass criteria:
- user confirms both plugins are installed and enabled
- Android Studio has been restarted if required

If only Flutter is installed, still require explicit confirmation that Dart is installed or enabled as well.

## 4. Verify Android SDK and Command-line Tools
In the normal training path, the Android SDK was already installed during the Android Studio first-run `Standard` setup.
Treat this stage as a verification and repair gate, not a default reinstallation step.

Primary verification:
```bash
fvm flutter doctor -v
```
Optional additional checks:
```bash
which sdkmanager
sdkmanager --version
```
Pass criteria:
- no blocking Android toolchain issue remains
- Android SDK is detected
- Android SDK Command-line Tools are detected
- any additional Android SDK repair items required by doctor are installed

If missing, ask the user to open Android Studio SDK Manager and install:
- Android SDK Command-line Tools
- any other missing Android SDK component explicitly named by doctor

Only ask the user to reinstall or add the base Android SDK here if `fvm flutter doctor -v` shows that the SDK is still missing.

This is a GUI step. Stop and ask for confirmation before continuing.

## 5. Accept Android licenses
Run:
```bash
fvm flutter doctor --android-licenses
```
Then verify:
```bash
fvm flutter doctor -v
```

Expected behavior:
- the command may print long license text
- the command may ask for multiple confirmations
- this is normal

Pass criteria:
- Android licenses are accepted
- no blocking Android toolchain issue remains
- the final output confirms that all SDK package licenses are accepted

## Required confirmation pattern for GUI steps
Ask the user to confirm completion with:
- Completed
- Not completed
- Failed
- Not sure
Also ask them to paste any error or observation.
