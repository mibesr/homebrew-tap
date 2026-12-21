cask "mygo-music" do
  arch arm: "arm64", intel: "amd64"

  version "0.0.1"
  sha256 arm:   "0000000000000000000000000000000000000000000000000000000000000000",
         intel: "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/egoist/mygo-music/releases/download/v#{version}/mygo-music-#{version}-darwin-#{arch}.dmg"
  name "MyGo Music"
  desc "Native music player you extend with plugins"
  homepage "https://egoist.dev"

  app "MyGo Music.app"

  zap trash: [
    "~/Library/Application Support/MyGo Music",
    "~/Library/Caches/MyGo Music",
    "~/Library/Preferences/dev.egoist.mygo-music.plist",
    "~/Library/Saved Application State/dev.egoist.mygo-music.savedState",
  ]
end
