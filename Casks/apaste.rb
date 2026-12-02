cask "apaste" do
  arch arm: "arm64", intel: "x86_64"

  version "0.13.0"
  sha256 arm:   "14b3bc912c8b2fd17932db45242510e75c9bc1e98a66e78964617b6632697836",
         intel: "9bc8f620709fad25bb1460675170c13852c69624e30833d6f2f11200d21bffed"

  url "https://github.com/AlliotTech/aPaste/releases/download/v#{version}/aPaste-v#{version}-#{arch}.dmg"
  name "aPaste"
  desc "SwiftUI-native paste manager"
  homepage "https://github.com/AlliotTech/aPaste"

  depends_on macos: :sequoia

  app "aPaste.app"
end
