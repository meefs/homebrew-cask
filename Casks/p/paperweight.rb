cask "paperweight" do
  version "1.5.0"
  sha256 "ee4f0f9d3e1fb7cba9c056d1f8953e60e6fe79ba9de3e10503c7cde1e1976d6a"

  url "https://github.com/wslyvh/paperweight/releases/download/v#{version}/Paperweight-#{version}.dmg"
  name "Paperweight"
  desc "Inbox scanner for finding personal data held by companies"
  homepage "https://www.paperweight.email/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Paperweight.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/email.paperweight.sfl*",
    "~/Library/Application Support/paperweight/Cache",
    "~/Library/Application Support/paperweight/GPUCache",
    "~/Library/Caches/email.paperweight",
    "~/Library/Caches/email.paperweight.ShipIt",
    "~/Library/Caches/paperweight-updater",
    "~/Library/Logs/paperweight",
    "~/Library/Preferences/email.paperweight.plist",
  ]
end
