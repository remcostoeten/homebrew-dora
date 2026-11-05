cask "dora" do
  version "0.43.0"
  sha256 "c98580b3a91afaae8a0a4c6076b844ab427b37eb45639825947d447cb1aa2afd"

  url "https://github.com/remcostoeten/dora/releases/download/v#{version}/Dora_#{version}_aarch64.dmg"
  name "Dora"
  desc "Lightweight Rust database manager for PostgreSQL, LibSQL, SQLite, and MySQL"
  homepage "https://github.com/remcostoeten/dora"

  depends_on arch: :arm64

  app "Dora.app"
end
