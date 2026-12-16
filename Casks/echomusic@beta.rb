cask "echomusic@beta" do
  arch arm: "arm64", intel: "x64"

  version "2.3.4-beta.1"
  sha256 arm:   "06c36c51ee310b4a2dc6f551bd76e92ae946625230452c3bf28bfeb492770f87",
         intel: "1d0d90018530ed86d70941b60dab43483619395d62f4efd86e8a68b9e928d428"

  url "https://github.com/hoowhoami/EchoMusic/releases/download/v#{version}/EchoMusic-#{version}-macOS-#{arch}.dmg"
  name "EchoMusic Beta"
  desc "Simple and powerful third-party music player (Beta)"
  homepage "https://github.com"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:[._-](?:alpha|beta|rc)\.?\d+)?)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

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
