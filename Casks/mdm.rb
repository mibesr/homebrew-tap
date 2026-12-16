cask "mister-download-manager" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.0"
  sha256 arm:   "8a9b...", # 填入实际 sha256（下文有自动生成命令）
         intel: "7c6d..."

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
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Mister Download Manager.app"]
  end

  zap trash: [
    "~/Library/Application Support/misterdownloadmanager",
    "~/Library/Caches/misterdownloadmanager",
    "~/Library/Preferences/com.misterdownloadmanager.plist",
  ]
end
