cask "trident" do
  version "0.1.0"
  sha256 "450d3e0dabeae1e645d3927170bd02fe8fc43fe92dede89cc44ef23128b15f83"

  url "https://github.com/DeeKahy/trident/releases/download/v#{version}/trident_#{version}_aarch64.dmg"
  name "Trident"
  desc "Fast, friendly git client for GitHub and GitLab"
  homepage "https://github.com/DeeKahy/trident"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "trident.app"

  zap trash: [
    "~/Library/Application Support/dev.trident.app",
    "~/Library/Caches/dev.trident.app",
    "~/Library/WebKit/dev.trident.app",
  ]

  caveats <<~EOS
    Trident is not code-signed yet, so macOS reports the quarantined app
    as "damaged". Install with the quarantine flag disabled:
      brew install --cask --no-quarantine deekahy/tap/trident
    or clear the flag after installing:
      xattr -dr com.apple.quarantine /Applications/trident.app
  EOS
end
