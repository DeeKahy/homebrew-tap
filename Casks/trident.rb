cask "trident" do
  version "0.1.1"
  sha256 "165f2513fff1f357e937ec0c00ea7202553eca2ad0d42038b13eacad918e2cbd"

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
