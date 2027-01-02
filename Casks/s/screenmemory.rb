cask "screenmemory" do
  version "2.7.1"
  sha256 "6b6c230dea0d44f594d393e9adb766ae74f1d870965320daa4ca3a7f7d02ff25"

  url "https://f005.backblazeb2.com/file/screenmemory/ScreenMemory.#{version}.dmg"
  name "ScreenMemory"
  desc "Record your screen and go back in time to see what you worked on"
  homepage "https://screenmemory.app/"

  livecheck do
    url "https://f005.backblazeb2.com/file/screenmemory/appcast.xml"
    strategy :sparkle
  end

  depends_on macos: :ventura

  app "ScreenMemory.app"

  zap trash: [
    "~/Library/HTTPStorages/com.jontelang.screenmemory",
    "~/Library/Preferences/com.jontelang.screenmemory.plist",
  ]
end
