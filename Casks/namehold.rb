cask "namehold" do
  version "0.9.0"
  sha256 "b9a34e94599c48b932452ff4c0d1cc682a5168514feebc7309c3645e6c60c65e"

  url "https://github.com/DimazzzZ/namehold-wallet/releases/download/v#{version}/Namehold_#{version}_universal.dmg"
  name "Namehold"
  desc "Non-custodial Handshake (HNS) wallet and TLD manager"
  homepage "https://github.com/DimazzzZ/namehold-wallet"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Namehold.app"

  # ~/.namehold holds the wallet database and is deliberately left out of zap.
  zap trash: [
    "~/Library/Caches/org.zhavoronkov.nameholdwallet",
    "~/Library/Preferences/org.zhavoronkov.nameholdwallet.plist",
    "~/Library/Saved Application State/org.zhavoronkov.nameholdwallet.savedState",
    "~/Library/WebKit/org.zhavoronkov.nameholdwallet",
  ]

  caveats <<~EOS
    Namehold is not signed with an Apple Developer ID, so macOS blocks the first launch.
    Allow it once with:
      xattr -dr com.apple.quarantine "#{appdir}/Namehold.app"
    or open it via System Settings > Privacy & Security > Open Anyway.
  EOS
end
