cask "echomusic@beta" do
  arch arm: "arm64", intel: "x64"

  version "2.3.4-beta.1"
  sha256 arm:   "填入arm64的sha256",
         intel: "填入x64的sha256"

  url "https://github.com/hoowhoami/EchoMusic/releases/download/v#{version}/EchoMusic-#{version}-macOS-#{arch}.dmg"
  name "EchoMusic Beta"
  desc "Third-party desktop music player for KuGou Concept Edition (Beta)"
  homepage "https://github.com/hoowhoami/EchoMusic"

  livecheck do
    url "https://github.com/hoowhoami/EchoMusic/releases"
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
    regex(/^v?(\d+(?:\.\d+)+(?:-beta\.\d+)?)$/i)
  end

  conflicts_with cask: "echomusic"

  app "EchoMusic.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/EchoMusic.app"]
    system_command "/usr/bin/codesign",
                   args: ["--force", "--deep", "--sign", "-", "#{appdir}/EchoMusic.app"]
  end

  zap trash: [
    "~/Library/Application Support/EchoMusic",
    "~/Library/Caches/EchoMusic",
    "~/Library/Logs/EchoMusic",
    "~/Library/Preferences/com.echomusic.app.plist",
    "~/Library/Saved Application State/com.echomusic.app.savedState",
  ]
end
