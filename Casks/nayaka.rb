cask "nayaka" do
  version "0.1.0"
  sha256 "3c22b121502af3eef36b31bca2eee61041f46aab6aac6d17884e8378a06b661b"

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
