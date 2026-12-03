cask "dora" do
  version "0.46.1"
  sha256 "17a1d297f472162290fc921ba7f675e20c6fbadc783e3a0383b9a12ed8ec315c"

  url "https://github.com/remcostoeten/dora/releases/download/v0.46.1/Dora_0.46.1_universal.dmg"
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
