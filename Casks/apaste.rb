cask "apaste" do
  arch arm: "arm64", intel: "x86_64"

  version "0.13.3"
  sha256 arm:   "65286f33719c1c78214cb6de32435104735e218f5db7eb6b4df66450ef0799d3",
         intel: "6ffc8b64e6532cf8fe91f73244c3f74d1fd0ce89df1cac19d7fffcc5bd56e33a"

  url "https://github.com/AlliotTech/aPaste/releases/download/v#{version}/aPaste-v#{version}-#{arch}.dmg"
  name "aPaste"
  desc "SwiftUI-native paste manager"
  homepage "https://github.com/AlliotTech/aPaste"

  depends_on macos: :sequoia

  app "aPaste.app"

  zap trash: [
    "~/Library/Caches/aPaste",
    "~/Library/Caches/com.alliot.aPaste",
    "~/Library/HTTPStorages/com.alliot.aPaste",
    "~/Library/Saved Application State/com.alliot.aPaste.savedState",
    "~/Library/WebKit/com.alliot.aPaste",
  ]

  caveats <<~EOS
    aPaste is ad-hoc signed and not notarized by Apple.
    After installing or upgrading, clear the macOS quarantine attribute once:
      xattr -dr com.apple.quarantine /Applications/aPaste.app

    Note: macOS binds Accessibility permissions to the ad-hoc signature of each build.
    After upgrading, if auto-paste or Paste Stack stops working, remove and re-add aPaste
    in System Settings -> Privacy & Security -> Accessibility (or run:
      tccutil reset Accessibility com.alliot.aPaste
    ).
  EOS
end
