cask "apaste" do
  arch arm: "arm64", intel: "x86_64"

  version "0.14.0"
  sha256 arm:   "5cdb8b286228e7dccbe8d06d43bbb791469ce3739758fde20be52e12108cef28",
         intel: "9d242762af2d0bba7b31d28be2778c271747510d7d17cd1b592156b77451f44a"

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
