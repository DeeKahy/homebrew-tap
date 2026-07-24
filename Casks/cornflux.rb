cask "cornflux" do
  version "0.1.0"
  sha256 "ef92f4c31b6d8cf432fecf029f5244e029b6eaeea934c2e9db4a4929a9a2ee63"

  url "https://github.com/DeeKahy/fluxer-apple/releases/download/v#{version}/CornFlux-macOS-Universal.dmg"
  name "CornFlux"
  desc "Native client for the Fluxer chat platform"
  homepage "https://github.com/DeeKahy/fluxer-apple"

  depends_on macos: :sequoia

  app "CornFlux.app"

  zap trash: [
    "~/Library/Application Support/dev.deekahy.fluxer.mac",
    "~/Library/Caches/dev.deekahy.fluxer.mac",
    "~/Library/HTTPStorages/dev.deekahy.fluxer.mac",
    "~/Library/Preferences/dev.deekahy.fluxer.mac.plist",
    "~/Library/WebKit/dev.deekahy.fluxer.mac",
  ]

  caveats <<~EOS
    CornFlux is not code-signed with a paid Developer certificate yet, so macOS
    quarantines it and reports the app as "damaged" on first launch. After
    installing, clear the quarantine flag:
      xattr -dr com.apple.quarantine /Applications/CornFlux.app
    or open it once, let macOS block it, then click Open Anyway under
    System Settings > Privacy & Security.
  EOS
end
