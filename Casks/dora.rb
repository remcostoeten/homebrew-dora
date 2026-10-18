cask "dora" do
  version "0.42.2"
  sha256 "1060512372fb1af5fe682342348c2034494ebf1fc65d231efc4cbaeecd9afb7a"

  url "https://github.com/remcostoeten/dora/releases/download/v#{version}/Dora_#{version}_aarch64.dmg"
  name "Dora"
  desc "Lightweight Rust database manager for PostgreSQL, LibSQL, SQLite, and MySQL"
  homepage "https://github.com/remcostoeten/dora"

  depends_on arch: :arm64

  app "Dora.app"
end
