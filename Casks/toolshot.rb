cask "toolshot" do
  version :latest
  sha256 :no_check

  url "https://github.com/DeeKahy/toolshot/releases/latest/download/Toolshot_universal.dmg"
  name "Toolshot"
  desc "Screenshot, annotation and color picker tool for the menu bar"
  homepage "https://github.com/DeeKahy/toolshot"

  app "Toolshot.app"

  zap trash: [
    "~/Library/Application Support/dev.deekahy.toolshot",
  ]
end
