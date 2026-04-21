# Step 2: FVM and Flutter 3.35.7 gates

## Goal
Install and verify Flutter `3.35.7` through FVM.

## 1. Verify FVM
Check:
```bash
which fvm
fvm --version
```
Pass criteria:
- `fvm` command exists
- `fvm --version` succeeds

If FVM is missing, install it:
```bash
brew tap leoafarias/fvm
brew install leoafarias/fvm/fvm
```
Verify again:
```bash
fvm --version
```

## 2. Verify whether Flutter `3.35.7` is already installed through FVM
Check:
```bash
fvm list
fvm flutter doctor -v
```
Pass criteria:
- `fvm list` shows Flutter `3.35.7`
- the installed version is marked as global
- `fvm flutter doctor -v` runs successfully

If not installed, run:
```bash
fvm install 3.35.7
fvm global 3.35.7
```
Verify:
```bash
fvm list
fvm flutter doctor -v
```
Pass criteria:
- `fvm list` shows `3.35.7` and marks it as global
- `fvm flutter doctor -v` runs successfully

## 3. First doctor gate
Run:
```bash
fvm flutter doctor -v
```
Pass criteria:
- the command runs successfully
- Flutter SDK itself has no blocking issue

Do not continue to Android or iOS setup until this command runs and its results are captured.

## Notes
- Prefer `fvm flutter ...` over bare `flutter ...`
- Do not use plain `fvm global` as a status command because it may open an interactive selector in FVM 4
- In a non-Flutter-project directory, prefer `fvm list` plus `fvm flutter doctor -v` over `fvm flutter --version` for verification
- do not recommend `flutter upgrade`
- do not recommend channel switching
