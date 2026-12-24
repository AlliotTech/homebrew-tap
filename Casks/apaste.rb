cask "apaste" do
  arch arm: "arm64", intel: "x86_64"

  version "0.13.4"
  sha256 arm:   "bd2d486580ff7f3a6d4208826234329a9a8b91d80a35e9d42ec3db55f94bb65a",
         intel: "b4f1eb6c53c346b4e460358ffc9c142111d48e8b12ff384408f235523ea6129d"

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
