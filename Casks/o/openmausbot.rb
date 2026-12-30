cask "openmausbot" do
  arch arm: "arm64", intel: "x64"

  version "0.1.228"
  sha256 arm:   "d068a24a3a58e0cf26ae17b7c4a67ead8c63342df6dba5fc73fc630d3a90e3c9",
         intel: "f9ad36b7578eddee82a5d89a67e943df54d5943b16477130b5b3600e96b77d24"

  url "https://github.com/milind-soni/OpenMausBot/releases/download/v#{version}/OpenMausBot-#{version}-#{arch}.dmg"
  name "MausBot"
  name "OpenMausBot"
  desc "Local-first chat app for running a team of AI agents"
  homepage "https://mausbot.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on macos: :monterey

  app "OpenMausBot.app"

  uninstall quit: "com.openmausbot.app"

  zap trash: [
        "~/.openmausbot-companion",
        "~/Library/Application Scripts/993D98NH4J.com.openmausbot.app.widgets",
        "~/Library/Application Scripts/com.openmausbot.app.widgets",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.openmausbot.app.sfl*",
        "~/Library/Application Support/openmausbot",
        "~/Library/Caches/com.openmausbot.app",
        "~/Library/Caches/openmausbot-updater",
        "~/Library/Containers/com.openmausbot.app.widgets",
        "~/Library/Group Containers/993D98NH4J.com.openmausbot.app.widgets",
        "~/Library/HTTPStorages/com.openmausbot.app",
        "~/Library/Logs/openmausbot",
        "~/Library/Preferences/com.openmausbot.app.plist",
        "~/Library/Saved Application State/com.openmausbot.app.savedState",
        "~/Library/WebKit/com.openmausbot.app",
      ],
      rmdir: "~/.openmausbot"
end
