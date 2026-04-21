# Step 5: devices and smoke test

## Goal
Confirm the machine can see a device and run a minimal Flutter app.

## 1. Verify at least one device or simulator
Check:
```bash
fvm flutter devices
```
Pass criteria:
- at least one runnable target is listed

If no target is available:
- for Android, ask the user to create and start an emulator in Android Studio AVD Manager or connect a physical device
- for iOS when required, ask the user to launch Simulator or connect a physical device

For the Android emulator path, guide the user through:
- Android Studio
- `Tools`
- `Device Manager`
- click `+`
- choose `Create Virtual Device`
- choose any device profile
- click `Next`
- click `Finish` to download and create the emulator
- start the emulator and wait for it to finish booting

This may require GUI interaction. Stop and ask for confirmation before continuing.

## 2. Run the smoke test
Create and run a minimal app:
```bash
mkdir -p ~/flutter_training
cd ~/flutter_training
fvm flutter create smoke_test_app
cd smoke_test_app
fvm flutter run
```

Expected first-run behavior:
- the first build may take a long time
- Flutter may download Android artifacts on first use
- Gradle may automatically install project-specific Android component versions
- this can include specific versions of NDK, Build-Tools, Platform, or CMake
- treat that auto-install flow as normal unless it fails with an actual error
- on iOS, `fvm flutter run` output may be overwhelmed by simulator or system logs even when the build succeeds

For iOS smoke tests, if the normal `fvm flutter run` output is too noisy to verify cleanly, use this fallback verification path:
```bash
find build/ios -maxdepth 5 -name Runner.app
xcrun simctl install <simulator-id> build/ios/Debug-iphonesimulator/Runner.app
xcrun simctl launch <simulator-id> <bundle-id>
```

For this fallback path, treat the smoke test as passed when:
- `Runner.app` was built successfully
- `simctl install` succeeds
- `simctl launch` returns a launched process identifier

Pass criteria:
- project creation succeeds
- build succeeds
- app launches on the selected device or simulator

If the app does not launch, stop and ask the user to paste the full output.

## Completion rule
Only declare success when both of these are true:
- `fvm flutter devices` shows a runnable target
- the smoke test app launches successfully
