cask "mister-download-manager" do
  arch arm: "arm64", intel: "x86_64"

  version "0.0.1"
  sha256 arm:   "0000000000000000000000000000000000000000000000000000000000000000",
         intel: "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/anefzaoui/misterdownloadmanager/releases/download/v#{version}/MisterDownloadManager-#{version}-macos-#{arch}.dmg"
  name "Mister Download Manager"
  desc "Open-source download manager written in Rust"
  homepage "https://misterdownloadmanager.com"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Mister Download Manager.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Mister Download Manager.app"]
  end

  zap trash: [
    "~/Library/Application Support/misterdownloadmanager",
    "~/Library/Caches/misterdownloadmanager",
    "~/Library/Preferences/com.misterdownloadmanager.plist",
  ]
end
