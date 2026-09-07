cask "upkeepy" do
  version "1.1.1"
  sha256 "8a15591e577f460e53b6c48611ff2d936f84499c39d0f781ba9256bcd5247fc6"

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
