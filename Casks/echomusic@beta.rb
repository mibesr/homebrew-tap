cask "echomusic@beta" do
  arch arm: "arm64", intel: "x64"

  version "2.3.4-beta.3"
  sha256 arm:   "1b012509fa91c8e851ff8a76a02e741307ce26915f6f855d15c65b189c917e9c",
         intel: "e298e3434091e9d1fb51e0caf29ce7d6d7bc441a7b476e86e3b9d40c61ea3ad2"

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
