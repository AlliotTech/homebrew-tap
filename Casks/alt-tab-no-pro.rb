cask "alt-tab-no-pro" do
  version "11.11.0"
  sha256 "5a3b3087102029ac6f4b01b31d0af55f56e2967dea6b820292c4737ece8ea860"

  url "https://github.com/AlliotTech/alt-tab-macos/releases/download/v#{version}/AltTab-no-pro-#{version}.zip"
  name "AltTab no-pro"
  desc "No-pro local build of AltTab"
  homepage "https://github.com/AlliotTech/alt-tab-macos"

  conflicts_with cask: "alt-tab"
  depends_on :macos

  app "AltTab.app"

  uninstall quit: "com.lwouis.alt-tab-macos"
end
