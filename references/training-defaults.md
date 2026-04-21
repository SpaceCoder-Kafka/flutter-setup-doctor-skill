# Training defaults

## Scope
- Support macOS only.
- Default training target is Android.
- iOS setup is required only when the user explicitly says iOS is needed.

## Flutter policy
- Use FVM as the only supported Flutter SDK management path.
- Required Flutter version: `3.35.7`
- Do not switch channels.
- Do not run `flutter upgrade` as part of training setup.

## Required training components
A machine is considered training-ready only when all required gates pass:
- Homebrew is available.
- Base CLI tools are available.
- FVM is available.
- `fvm flutter --version` reports `3.35.7`.
- `fvm flutter doctor -v` has no blocking issues for the required platform.
- Android Studio is installed.
- Android Studio has both Flutter and Dart plugins enabled.
- Android SDK and Android SDK Command-line Tools are installed.
- Android licenses are accepted.
- At least one runnable device or simulator is available.
- The smoke test app launches successfully.

## iOS policy
If iOS is required, the machine is not ready until these also pass:
- Xcode is installed.
- Xcode command-line path is set.
- Xcode license is accepted.
- `fvm flutter doctor -v` shows no blocking iOS issues.

## Installation sources
Use the default installation sources for the IDEs:
- Android Studio: `brew install --cask android-studio`
- Xcode: `open "macappstore://itunes.apple.com/app/id497799835"`

`assets/` may still contain helper shell scripts or a smoke test template.
