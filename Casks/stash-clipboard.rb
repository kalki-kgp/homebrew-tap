cask "stash-clipboard" do
  version "1.0.5"
  sha256 "013b93b76c94b86d55e9011f6515afb863b6805c49904bf48cd69907f1818578"

  url "https://github.com/kalki-kgp/stash/releases/download/v#{version}/Stash-#{version}.dmg"
  name "Stash"
  desc "Clipboard history that stays small"
  homepage "https://stash.paperknife.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Stash.app"

  zap trash: [
    "~/Library/Application Support/Stash",
    "~/Library/Preferences/dev.kalki.stash.plist",
  ]

  caveats <<~EOS
    Stash is not notarized by Apple yet. If macOS says it can't be opened, run:
      xattr -dr com.apple.quarantine /Applications/Stash.app
    or open it once with right-click → Open (macOS 14), or click Open Anyway in System Settings → Privacy & Security (macOS 15 and later).
  EOS
end
