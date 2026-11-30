# DeeKahy's Homebrew tap

```sh
brew install --cask deekahy/tap/cornflux
brew install --cask deekahy/tap/poe-price-check
brew install --cask deekahy/tap/toolshot
brew install --cask deekahy/tap/trident
```

`poe-price-check` is built from source on your Mac (needs Xcode), so the note
below does not apply to it.

The other apps are not code-signed with a paid Developer certificate yet, so macOS
quarantines them and may report a fresh install as "damaged" on first launch.
Clear the quarantine flag after installing, for example:

```sh
xattr -dr com.apple.quarantine /Applications/CornFlux.app
```

or open the app once, let macOS block it, then click Open Anyway under
System Settings, Privacy and Security.
