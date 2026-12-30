cask "echomusic@beta" do
  arch arm: "arm64", intel: "x64"

  version "2.3.4-beta.6"
  sha256 arm:   "497ea000455246ec42abd7b9b38e031a75bb03d2015f7fbad9e91c2cd8b65590",
         intel: "8868b932c6a55954374ef76110be0445af692b7aa69312b0ed3b7e20b347e0d5"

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
