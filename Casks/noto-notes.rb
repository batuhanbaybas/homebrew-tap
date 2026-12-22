cask "noto-notes" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.1"
  sha256 arm:   "bb55fc9ff360c46e9206a60e3099d9f604bb5e400427edfde1a0b77966d50b31",
         intel: "7d149676ac8d033bb11da2765e1aa638a9f6a0e9cde5a3deacfe201e24b6352f"

  url "https://github.com/batuhanbaybas/noto/releases/download/v#{version}/noto_#{version}_#{arch}.dmg"
  name "noto"
  desc "Local-first floating sticky notes"
  homepage "https://github.com/batuhanbaybas/noto"

  depends_on :macos

  app "noto.app"

  uninstall quit: "com.batuhan.noto"

  # Notes live in ~/Library/Application Support/com.batuhan.noto and are left
  # alone on purpose, even by `--zap`.
  zap trash: [
    "~/Library/Caches/com.batuhan.noto",
    "~/Library/LaunchAgents/noto.plist",
    "~/Library/WebKit/com.batuhan.noto",
  ]

  caveats <<~EOS
    noto is not signed or notarized, so macOS blocks its first launch.
    Open it once, then allow it under:
      System Settings -> Privacy & Security -> Open Anyway
  EOS
end
