cask "echomusic@beta" do
  arch arm: "arm64", intel: "x64"

  version "0.0.1"
  sha256 arm:   "0000000000000000000000000000000000000000000000000000000000000000",
         intel: "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/hoowhoami/EchoMusic/releases/download/v#{version}/EchoMusic-#{version}-macOS-#{arch}.dmg"
  name "EchoMusic Beta"
  desc "Third-party desktop music player for KuGou Concept Edition (Beta)"
  homepage "https://github.com/hoowhoami/EchoMusic"

  livecheck do
    url :homepage
    strategy :github_releases do |json, regex|
      json.filter_map { |r| r["tag_name"]&.[](regex, 1) unless r["draft"] }
    end
    regex(/^v?(\d+(?:\.\d+)+(?:-beta\.\d+)?)$/i)
  end

  conflicts_with cask: "echomusic"

  app "EchoMusic.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/EchoMusic.app"]
    system_command "/usr/bin/codesign", args: ["--force", "--deep", "--sign", "-", "#{appdir}/EchoMusic.app"]
  end

  zap trash: [
    "~/Library/Application Support/EchoMusic",
    "~/Library/Caches/EchoMusic",
    "~/Library/Logs/EchoMusic",
    "~/Library/Preferences/com.echomusic.app.plist",
    "~/Library/Saved Application State/com.echomusic.app.savedState",
  ]
end
