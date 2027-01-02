cask "115wangpan" do
  version "1.1.2"
  sha256 "6457e67260c4fee6aa709796853a25a55357b54045904f93d62f421a25dd25ea"

  url "https://down.115.com/client/115wp/mac/115%E7%BD%91%E7%9B%98-#{version}-macos-universal.dmg"
  name "115wangpan"
  name "115网盘"
  desc "Client for the 115 cloud storage service"
  homepage "https://115.com/product_wangpan"

  livecheck do
    url "https://appversion.115.com/1/web/26.0/api/getMultiVer?clients=115wangpan_macOS"
    strategy :json do |json|
      json.dig("data", "115wangpan_macOS", "version_code")
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "115网盘.app"

  zap trash: [
    "~/Library/Application Support/com.115.wangpan115.mac",
    "~/Library/Caches/com.115.wangpan115.mac",
    "~/Library/Logs/115网盘",
    "~/Library/WebKit/com.115.wangpan115.mac",
  ]
end
