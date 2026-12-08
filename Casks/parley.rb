cask "parley" do
  version "0.1.0"
  sha256 "16d421b579c54cf90b01a457331281f7cdf53df4f45b4639d3e1f76a1ef2513e"

  url "https://github.com/ksarink/parley/releases/download/v#{version}/Parley-#{version}.zip"
  name "Parley"
  desc "Native client for Mumble voice chat servers"
  homepage "https://github.com/ksarink/parley"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Parley.app"

  zap trash: [
    "~/Library/Application Support/Parley",
    "~/Library/Caches/de.flyingcodes.parley",
    "~/Library/HTTPStorages/de.flyingcodes.parley",
    "~/Library/Preferences/de.flyingcodes.parley.plist",
    "~/Library/Saved Application State/de.flyingcodes.parley.savedState",
  ]

  # Signed with a fixed, self-signed certificate (no Developer ID yet, PLAN.md, M6): macOS asks
  # once. Upgrades keep that approval, as Homebrew checks the new version has the same signer.
  caveats <<~EOS
    Parley isn't notarized yet. The first time, macOS blocks it: open
    System Settings › Privacy & Security and click "Open Anyway".
    Later upgrades keep that approval.
  EOS
end
