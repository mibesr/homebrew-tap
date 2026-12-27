cask "echomusic@beta" do
  arch arm: "arm64", intel: "x64"

  version "2.3.4-beta.5"
  sha256 arm:   "8e84d1c884366b43a5dee99a23ce9f7a13097401db74a8c01ebf6b356ec630cb",
         intel: "969d13bf388ce816428e857b0a5c342f92608b91df5d7845213c5a1c95633895"

  url "https://github.com/hoowhoami/EchoMusic/releases/download/v#{version}/EchoMusic-#{version}-macOS-#{arch}.dmg"
  name "EchoMusic Beta"
  desc "Simple and powerful third-party music player (Beta)"
  homepage "https://github.com"

  app "EchoMusic.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/EchoMusic.app"]
    system_command "/usr/bin/codesign", args: ["--force", "--deep", "--sign", "-", "#{appdir}/EchoMusic.app"]
  end

  zap trash: [
    "~/Library/Application Support/EchoMusic",
    "~/Library/Caches/EchoMusic",
    "~/Library/Logs/EchoMusic",
    "~/Library/Preferences/cc.cd.echomusic.plist",
    "~/Library/Saved Application State/cc.cd.echomusic.savedState",
  ]
end
