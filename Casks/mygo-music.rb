cask "mygo-music" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.27"
  sha256 arm:   "82a5569d9d018e1825cc00d59951609e3043e045699f8eb1a4cd4521bc8c016b",
         intel: "750577746ffa806ccf3d87c7433e694b8077d6a6d97cd43e9a42140ba1ab327e"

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
