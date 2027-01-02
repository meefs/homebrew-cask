cask "heptabase" do
  arch arm: "-arm64"
  os macos: "#{arch}-mac.zip", linux: ".AppImage"

  version "1.120.5"
  sha256 arm:          "c8bc1efe605252e1ea541da12b63b1f7ee4de3af2de6524a7b82fcb82dcd3dd4",
         intel:        "c1c1cb18ead54e4bc15e9db3b6606b34c81dbcd9fcae51f078f20e34c0269e5b",
         x86_64_linux: "6c69cf5413a59a5cd4edc1c230ddfd984cf8d2f56e6b69b229eae51c46e32f9d"

  on_macos do
    depends_on macos: :monterey

    app "Heptabase.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.projectmeta.projectmeta.sfl*",
      "~/Library/Preferences/app.projectmeta.projectmeta.plist",
      "~/Library/Saved Application State/app.projectmeta.projectmeta.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Heptabase-#{version}.AppImage", target: "Heptabase.AppImage"

    zap trash: "~/.config/project-meta"
  end

  url "https://github.com/heptameta/project-meta/releases/download/v#{version}/Heptabase-#{version}#{os}"
  name "Hepta"
  desc "Note-taking tool for visual learning"
  homepage "https://heptabase.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
