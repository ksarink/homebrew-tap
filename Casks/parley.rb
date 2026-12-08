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
  depends_on macos: ">= :sequoia"

  app "Parley.app"

  # Not signed with a Developer ID yet (PLAN.md, M6): without this, macOS blocks every new
  # version until "Open Anyway" in System Settings › Privacy & Security. Remove once notarized.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Parley.app"]
  end

  zap trash: [
    "~/Library/Application Support/Parley",
    "~/Library/Caches/de.flyingcodes.parley",
    "~/Library/HTTPStorages/de.flyingcodes.parley",
    "~/Library/Preferences/de.flyingcodes.parley.plist",
    "~/Library/Saved Application State/de.flyingcodes.parley.savedState",
  ]
end
