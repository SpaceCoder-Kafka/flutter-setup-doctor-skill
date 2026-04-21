# Step 4: Xcode and iOS gates

## Goal
Complete the iOS toolchain only when iOS is explicitly required.

## 1. Check whether iOS is required
If the user does not explicitly say iOS is needed, skip this entire reference.

## 2. Verify Xcode installation
Check:
```bash
ls /Applications | grep Xcode
xcode-select -p
```
Pass criteria:
- `/Applications/Xcode.app` exists
- `xcode-select -p` returns a valid developer path after configuration

If Xcode is missing:
- run:
```bash
open "macappstore://itunes.apple.com/app/id497799835"
```
- ask the user to install Xcode from the App Store page that opens
- require confirmation after Xcode finishes installing

This is a GUI step. Stop and ask for confirmation before continuing.

## 3. Set Xcode command-line path
Before running `xcode-select`, ask the user to:
- open Xcode
- if Xcode requires creating a starter project before the IDE is fully usable, guide the user through:
  - `Create a new Project`
  - `App`
  - `Next`
  - project name: `helloworld`
  - bundle identifier: `com.example`
  - `Next`
- on the `Platform` step, keep the default `macOS xx` selection
- also select `iOS xx`
- click `Download & Install`
- wait for the platform installation to finish

Exception handling:
- if Xcode shows a popup that iOS Simulator download failed
- tell the user this is a recoverable install failure, not a full setup failure
- ask the user to click retry or re-download from the popup
- require confirmation only after the simulator runtime finishes installing successfully

This is a GUI step. Stop and ask for confirmation before continuing.

Then run:
```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
```
Verify:
```bash
xcode-select -p
```
Pass criteria:
- returned path matches the active Xcode developer directory

## 4. Run first launch initialization
Run:
```bash
sudo xcodebuild -runFirstLaunch
```
Verify:
```bash
sudo xcodebuild -checkFirstLaunchStatus
```
Pass criteria:
- the first-launch initialization has completed or the check reports no pending first-launch tasks

## 5. Accept Xcode license
Run:
```bash
sudo xcodebuild -license
```
This may require interactive approval.
If the prompt asks for acceptance, tell the user to:
- review or scroll through the agreement as needed
- type `agree`
- press Enter

Stop and ask the user to confirm completion if needed.

## 6. Re-run doctor
Run:
```bash
fvm flutter doctor -v
```
Pass criteria:
- no blocking iOS toolchain issue remains for the required training scope

## Optional check
If the training uses iOS Simulator, the user may launch it with:
```bash
open -a Simulator
```
