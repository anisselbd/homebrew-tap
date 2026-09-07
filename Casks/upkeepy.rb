cask "upkeepy" do
  version "1.1.0"
  sha256 "92c2da217ed39b955dae76045dc6df4ff3edaaab61e4e05b41cd26be394ca242"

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
