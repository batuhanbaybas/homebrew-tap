cask "noto-notes" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.5"
  sha256 arm:   "aa6758429fc76acf896929d603bbb4f3247bfd0f082fd798e35e8dca47098747",
         intel: "5b075e4af4232d83fb5b172b9bf162fcfc18cefd8df6f6ced6208e9b03085064"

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
