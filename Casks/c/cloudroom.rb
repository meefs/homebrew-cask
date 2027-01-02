cask "cloudroom" do
  version "233"
  sha256 "f7988affda14ed321ed71f3e8979a40cc24963971a98ba9fcc3f4facf87b3466"

  url "https://github.com/davidondrej/cloudroom/releases/download/gui-v#{version}/Cloudroom-v#{version}-arm64.zip"
  name "Cloudroom"
  desc "Cloud sandboxes for coding agents"
  homepage "https://www.cloudroom.dev/"

  livecheck do
    url :url
    regex(/^gui[._-]v?(\d+(?:\.\d+)*)$/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Cloudroom.app"

  uninstall launchctl: "dev.cloudroom.gui.ShipIt"

  zap trash: [
    "~/.cloudroom",
    "~/Library/Application Support/Cloudroom",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.cloudroom.gui.sfl*",
    "~/Library/Caches/@cloudroomdesktop-updater",
    "~/Library/Caches/dev.cloudroom.gui",
    "~/Library/Caches/dev.cloudroom.gui.ShipIt",
    "~/Library/HTTPStorages/dev.cloudroom.gui",
    "~/Library/LaunchAgents/dev.cloudroom.preview.*.plist",
    "~/Library/Preferences/dev.cloudroom.gui.plist",
    "~/Library/Saved Application State/dev.cloudroom.gui.savedState",
  ]
end
