cask "mdhero" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "dmg", linux: "AppImage"

  version "0.2.14"
  sha256 arm:          "b3a61f5604b8712a2105813f79cfb59bd3277ab714b7104c221b50a8bc6e8572",
         arm64_linux:  "4ce8b1626d9eac3a62498b55b2aa80ac9f0f2601d5e1f791f4ce571e3c7309f2",
         x86_64_linux: "3760d71d7ee587a9316a6ca547cdbbda92647ebd6baccede25f1f7430b8fda4b"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :monterey

    app "MDHero.app"

    zap trash: [
      "~/Library/Application Scripts/com.mdhero.app.quicklook",
      "~/Library/Application Support/com.mdhero.app",
      "~/Library/Caches/com.mdhero.app",
      "~/Library/Containers/com.mdhero.app.quicklook",
      "~/Library/WebKit/com.mdhero.app",
    ]
  end
  on_linux do
    app_image "MDHero_#{version}_#{arch}.#{os}", target: "MDHero.AppImage"

    zap trash: [
      "~/.config/com.mdhero.app",
      "~/.local/share/com.mdhero.app",
    ]
  end

  url "https://github.com/vaibhav-kakde-in/mdhero/releases/download/v#{version}/MDHero_#{version}_#{arch}.#{os}"
  name "MDHero"
  desc "Markdown viewer and editor"
  homepage "https://mdhero.app/"
end
