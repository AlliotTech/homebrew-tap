cask "apaste" do
  arch arm: "arm64", intel: "x86_64"

  version "0.13.1"
  sha256 arm:   "205f7386531af30ff7c1919cbf861b274236291c73b227c7d89d872fffd1c17e",
         intel: "0fb494c71b4ca2f80be5d5fbc4cecc9e101d907f9c71d29ecdba5a26d24824f7"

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
