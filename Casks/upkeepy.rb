cask "upkeepy" do
  version "1.0.0"
  sha256 "fcdc6f93900c8f7ce4af325a5b4144fb564b75c2285eb6186192dafe5c443b9c"

  url "https://github.com/anisselbd/upkeepy/releases/download/v#{version}/UpKeepy-#{version}.dmg",
      verified: "github.com/anisselbd/upkeepy/"
  name "UpKeepy"
  desc "Menu bar app that keeps Homebrew, npm, RubyGems and macOS up to date"
  homepage "https://upkeepy.fr/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "UpKeepy.app"

  zap trash: [
    "~/Library/Preferences/fr.anisse.upkeepy.plist",
  ]
end
