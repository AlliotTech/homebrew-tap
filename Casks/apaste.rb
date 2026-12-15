cask "apaste" do
  arch arm: "arm64", intel: "x86_64"

  version "0.13.2"
  sha256 arm:   "4f8b992904daf3aea9f41493931024c5d8836bd7cc97768a5d1b8db71bb58581",
         intel: "850223a851f5bcbf8c6f9d4cd6bc4aa0981d691b80b0d44d6ae12fb83186f23f"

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
