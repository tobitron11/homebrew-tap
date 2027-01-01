# Homebrew tap for Voice Drop

Voice Drop is global voice input for [Orca](https://github.com/stablyai/orca): hold a hotkey in any app, speak, and the text goes to the agent or bot you picked. Source and details: [tobitron11/voice-drop](https://github.com/tobitron11/voice-drop).
Apple silicon, macOS 14 or later, the Command Line Tools (`xcode-select --install`) and Orca.

```sh
brew tap tobitron11/tap
brew trust tobitron11/tap   # Homebrew 7 loads formulae only from taps you trust
brew install voice-drop     # builds from source, about a minute
voice-drop signing-cert     # once: keeps macOS permissions across upgrades
voice-drop install          # copies the app to /Applications and starts it
```

Update: `brew upgrade voice-drop && voice-drop install`
Remove: `voice-drop uninstall && brew uninstall voice-drop`

## Releasing a new version

1. In voice-drop: raise `CFBundleShortVersionString` in `Resources/Info.plist`, commit, tag `vX.Y.Z`, push the tag.
2. Here: set `tag:` and `revision:` in `Formula/voice-drop.rb` to the new tag and its commit, push.
