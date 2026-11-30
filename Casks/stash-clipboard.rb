cask "stash-clipboard" do
  version "1.0.3"
  sha256 "b6a7f9fbfaf76622921fe69c099240927bc715913442ce214e739f0d5415908f"

  url "https://github.com/kalki-kgp/stash/releases/download/v#{version}/Stash-#{version}.dmg"
  name "Stash"
  desc "Clipboard history that stays small"
  homepage "https://stash.paperknife.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Stash.app"

  zap trash: [
    "~/Library/Application Support/Stash",
    "~/Library/Preferences/dev.kalki.stash.plist",
  ]

  caveats <<~EOS
    Stash is not notarized by Apple yet. If macOS says it can't be opened, run:
      xattr -dr com.apple.quarantine /Applications/Stash.app
    or open it once with right-click → Open.
  EOS
end
