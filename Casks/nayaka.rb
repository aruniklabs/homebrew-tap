cask "nayaka" do
  version "0.1.0"
  sha256 "8afda97db3368278e6aed15df2e2818e264b7f98fceaf7a23d02240c8421a451"

  url "https://github.com/aruniklabs/nayaka/releases/download/v#{version}/Nayaka_#{version}_aarch64.dmg"
  name "Nayaka"
  desc "Desktop window for running coding agents side by side"
  homepage "https://github.com/aruniklabs/nayaka"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Nayaka.app"

  zap trash: [
    "~/Library/Caches/id.aruniklabs.nayaka",
    "~/Library/Preferences/id.aruniklabs.nayaka.plist",
    "~/Library/Saved Application State/id.aruniklabs.nayaka.savedState",
    "~/Library/WebKit/id.aruniklabs.nayaka",
  ]

  caveats <<~EOS
    Nayaka is not notarized by Apple, so macOS blocks it the first time.
    Open it once and close the message. Then go to System Settings,
    Privacy & Security, and choose Open Anyway.
  EOS
end
