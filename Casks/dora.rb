cask "dora" do
  version "0.48.0"
  sha256 "7c9956df077e7e3d3ff6cd8db365cb2ff21c514ff1f78d27f8e1e64a79b00ea4"

  url "https://github.com/remcostoeten/dora/releases/download/v0.48.0/Dora_0.48.0_universal.dmg"
  name "Dora"
  desc "Database client for PostgreSQL, MySQL, SQLite, libSQL, D1 and DuckDB"
  homepage "https://github.com/remcostoeten/dora"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Dora.app"

  # Dora is not notarized, so Gatekeeper would refuse to open a quarantined copy.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Dora.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.Dora.dev",
    "~/Library/Caches/com.Dora.dev",
    "~/Library/Preferences/com.Dora.dev.plist",
    "~/Library/Saved Application State/com.Dora.dev.savedState",
    "~/Library/WebKit/com.Dora.dev",
  ]
end
