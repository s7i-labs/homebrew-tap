# S7I Labs Homebrew Tap

Homebrew casks for apps from [S7I Labs](https://github.com/s7i-labs).

## Install

```sh
brew install --cask s7i-labs/tap/aero
```

Or tap once, then install by name:

```sh
brew tap s7i-labs/tap
brew install --cask aero
```

## Casks

| Cask | App | Notes |
| --- | --- | --- |
| `aero` | Aero, a Go editor for macOS (Apple silicon) | Installs `Aero.app` and links the `aero` command-line tool. Needs macOS 14 (Sonoma) or later on Apple silicon. Signed and notarized by S7I Labs. |
| `kvmate` | KVMate, a Mac remote for computers with Intel AMT | Installs `KVMate.app`. Needs macOS 15 (Sequoia) or later. Signed and notarized by S7I Labs. |

## Update and uninstall

```sh
brew upgrade --cask aero
brew uninstall --cask aero
```

## Issues

Report a problem with a cask in this repository's issues. Report problems with the app itself to the app's project.
