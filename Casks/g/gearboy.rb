cask "gearboy" do
  arch arm: "arm64", intel: "intel"

  sha256 arm:   "d0cf6757321ba4aa444aab45d23a6bb7bbcaa5061fea362c72c04c2daea1e081",
         intel: "e7559a2dc2f9037745a163d2e38376433d50ae8fd2e31741b0be96551a9509cf"

  on_arm do
    version "3.8.25"
  end
  on_intel do
    version "3.8.24"

    livecheck do
      skip "Legacy version"
    end
  end

  url "https://github.com/drhelius/Gearboy/releases/download/#{version}/Gearboy-#{version}-desktop-macos-#{arch}.zip"
  name "Gearboy"
  desc "Game Boy and Game Boy Color emulator"
  homepage "https://github.com/drhelius/Gearboy"

  depends_on :macos
  container nested: "Gearboy.app.zip"

  app "Gearboy.app"

  uninstall quit: "com.drhelius.Gearboy"

  zap trash: "~/Library/Saved Application State/me.ignaciosanchez.Gearboy.savedState"
end
