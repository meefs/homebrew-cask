cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.37.1"
  sha256 arm:   "8c355a21c51a291428b0d50f2d686222a871d127ac0a717b1c846cce836da0a5",
         intel: "5f6947a817d83823f8ddfeaad760ce3c02c3adb19055504e48ad2c40b0ee63b9"

  url "https://github.com/fballiano/drivecraft/releases/download/v#{version}/DriveCraft-#{version}-macos-#{arch}.zip"
  name "DriveCraft"
  desc "Sync client for OneDrive, Dropbox, Box and other cloud storage services"
  homepage "https://drivecraft.fabrizioballiano.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "DriveCraft.app"

  uninstall launchctl: "io.github.fballiano.drivecraft",
            quit:      "io.github.fballiano.drivecraft"

  zap trash: [
    "~/Library/Application Support/drivecraft",
    "~/Library/Application Support/io.github.fballiano.drivecraft",
    "~/Library/Preferences/io.github.fballiano.drivecraft.plist",
  ]
end
