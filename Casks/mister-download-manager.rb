cask "mister-download-manager" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.0"
  sha256 arm:   "d7cefaeb7d49d0f358b95529a816e5239c04f537a4972692e7684e8e451df6f1",
         intel: "b7f21eac93c741d930b8f4c0e99f27130f2181f2b0138df54292e2cd6d647a96"

  url "https://github.com/anefzaoui/misterdownloadmanager/releases/download/v#{version}/MisterDownloadManager-#{version}-macos-#{arch}.dmg"
  name "Mister Download Manager"
  desc "Open-source download manager written in Rust"
  homepage "https://misterdownloadmanager.com"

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
