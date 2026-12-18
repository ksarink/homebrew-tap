cask "parley" do
  version "0.3.0"
  sha256 "bdc255999b4504bd283223d464c6a4c3b500b5cd8eefae0dc0a41daec246043f"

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
