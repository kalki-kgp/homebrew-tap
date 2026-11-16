# kalki-kgp/tap

Homebrew casks for apps by PaperKnife.

(Homebrew's own `stash` cask is a different app, a network tool, so ours is `stash-clipboard`.)

```sh
brew tap kalki-kgp/tap
brew trust kalki-kgp/tap     # Homebrew 7+ asks you to trust third-party taps once
brew install --cask stash-clipboard
```

Stash isn't notarized yet. If macOS refuses to open it, run
`xattr -dr com.apple.quarantine /Applications/Stash.app` or right-click → Open once.

| Cask | App |
|---|---|
| `stash-clipboard` | [Stash](https://stash.paperknife.app): clipboard history for macOS that stays small |
