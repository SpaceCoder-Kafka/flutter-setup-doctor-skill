# Step 1: macOS and base CLI gates

## Goal
Confirm the machine is macOS and can execute the minimum required CLI setup path.

## 1. Verify macOS
Check:
```bash
uname -s
sw_vers
```
Pass criteria:
- `uname -s` returns `Darwin`
- `sw_vers` returns macOS version data

If this fails, stop. This skill supports macOS only.

## 2. Verify shell
Check:
```bash
echo $SHELL
```
Pass criteria:
- a valid shell path is returned
- default to zsh unless the output clearly indicates bash

## 3. Verify Homebrew
Check:
```bash
which brew
brew --version
```
If Homebrew is missing, install it:
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```
Verify again:
```bash
brew --version
```
Pass criteria:
- `brew --version` succeeds

## 4. Verify base CLI tools
Check:
```bash
git --version
curl --version
unzip -v
which git
which curl
which unzip
```
Pass criteria:
- `git`, `curl`, and `unzip` are available

If one or more are missing, try:
```bash
xcode-select --install
```
Important:
- this installs Command Line Tools
- it does not require the full Xcode app
- it may open a GUI installer

If a GUI installer opens, stop and ask the user to complete it.
Then verify again:
```bash
git --version
curl --version
unzip -v
```

## Required confirmation pattern for GUI steps
Ask the user to confirm completion with:
- Completed
- Not completed
- Failed
- Not sure
Also ask them to paste any error or observation.
