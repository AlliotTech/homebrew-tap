cask "alt-tab-no-pro" do
  version "11.10.2"
  sha256 "d56b1bb3ae3854b8c797b6c49ad435b09cf19e9ddb11f5e91d83ef59aaa73175"

  url "https://github.com/AlliotTech/alt-tab-macos/releases/download/v#{version}/AltTab-no-pro-#{version}.zip"
  name "AltTab no-pro"
  desc "No-pro local build of AltTab"
  homepage "https://github.com/AlliotTech/alt-tab-macos"

  conflicts_with cask: "alt-tab"
  depends_on :macos

  app "AltTab.app"

  uninstall quit: "com.lwouis.alt-tab-macos"
end
