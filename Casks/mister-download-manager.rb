cask "mister-download-manager" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.1"
  sha256 arm:   "daf5bba9ac775323e5ed3413c12fdbe3aea82e6df35953121ccb45f3a02ec96f",
         intel: "548f822c4e3923b87958beebbe75cd26b58e31f774df5227a11d89c97b1178df"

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
