cask "yingxia" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.63"
  sha256 :no_check

  url "https://download.getmegaportal.com/yingxia/#{version}/Yingxia-#{version}-macos-#{arch}.dmg"
  name "Yingxia"
  name "映匣"
  desc "Native SwiftUI TVBox player for Mac"
  homepage "https://getmegaportal.com"

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Yingxia.app"

  zap trash: [
    "~/Library/Application Support/Yingxia",
    "~/Library/Caches/Yingxia",
    "~/Library/HTTPStorages/com.getmegaportal.yingxia",
    "~/Library/Preferences/com.getmegaportal.yingxia.plist",
    "~/Library/Saved Application State/com.getmegaportal.yingxia.savedState",
  ]
end
