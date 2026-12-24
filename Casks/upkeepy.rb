cask "upkeepy" do
  version "1.1.4"
  sha256 "82b337930f3dbc3a53579d0ef0ea47adbd816b33c63acd9a1186f198cfbe2109"

  url "https://github.com/anisselbd/upkeepy/releases/download/v#{version}/UpKeepy-#{version}.dmg"
  name "UpKeepy"
  desc "Menu bar app that keeps Homebrew, npm, RubyGems and macOS up to date"
  homepage "https://upkeepy.fr/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "UpKeepy.app"

  zap trash: [
    "~/Library/Preferences/fr.anisse.upkeepy.plist",
  ]
end
