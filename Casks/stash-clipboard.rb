cask "stash-clipboard" do
  version "1.0.4"
  sha256 "e4315558a05bdae713211922fd928dbf9c2224e43651e506e00d26e014b0254f"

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
