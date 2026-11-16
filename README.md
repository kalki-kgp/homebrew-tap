# kalki-kgp/tap

Homebrew casks for apps by PaperKnife.

```sh
brew tap kalki-kgp/tap
brew trust kalki-kgp/tap     # Homebrew 7+ asks you to trust third-party taps once
brew install --cask stash
```

Stash isn't notarized yet. If macOS refuses to open it, run
`xattr -dr com.apple.quarantine /Applications/Stash.app` or right-click → Open once.

| Cask | App |
|---|---|
| `stash` | [Stash](https://stash.paperknife.app): clipboard history for macOS that stays small |
