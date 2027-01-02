cask "gearsystem" do
  arch arm: "arm64", intel: "intel"

  on_arm do
    version "3.9.29"
    sha256 "b6bd66e971649d5d7c6227e997880a4c6732ad0fcd472ec20076eb4802e3d40f"
  end
  on_intel do
    version "3.9.28"
    sha256 "9d89dee1cbd1ae11e6988b64363966227bfac448a311cc33aeb2e7a4e490ff07"

    livecheck do
      skip "Legacy version"
    end
  end

  url "https://github.com/drhelius/Gearsystem/releases/download/#{version}/Gearsystem-#{version}-desktop-macos-#{arch}.zip"
  name "Gearsystem"
  desc "Sega Master System, Game Gear and SG-1000 emulator"
  homepage "https://github.com/drhelius/Gearsystem"

  depends_on :macos
  container nested: "Gearsystem.app.zip"

  app "Gearsystem.app"

  uninstall quit: "com.drhelius.Gearsystem"

  zap trash: "~/Library/Saved Application State/me.ignaciosanchez.Gearsystem.savedState"
end
