cask "airi" do
  arch arm: "arm64", intel: "x64"

  version "0.17.3"
  sha256 arm:   "685fd95c39536c3a496115d55db5926a80e4cb0c7f176c20af31b7c132c7ace2",
         intel: "7e6a7d343137bad429581ac0e4d03eb305949f784067f5340397b438719e24b0"

  url "https://github.com/moeru-ai/airi/releases/download/v#{version}/AIRI-#{version}-darwin-#{arch}.dmg"
  name "AIRI"
  desc "AI companion and VTuber application"
  homepage "https://airi.moeru.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "airi.app"

  uninstall quit: "ai.moeru.airi"

  zap trash: [
    "~/Library/Application Support/ai.moeru.airi",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ai.moeru.airi.sfl*",
    "~/Library/Preferences/ai.moeru.airi.plist",
  ]
end
