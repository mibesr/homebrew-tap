cask "echomusic@beta" do
  arch arm: "arm64", intel: "x64"

  version "2.3.4-beta.2"
  sha256 arm:   "7d3275947dbfe2d5df91f7de4196a3bea35df44803537442a7e1097cf43bbb64",
         intel: "0a2d288a9ba4e2cd484d05e97c91835227283f93fbf822bf4c2840b475b7be96"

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
