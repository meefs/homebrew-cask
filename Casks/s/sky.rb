cask "sky" do
  version "0.5.5"
  sha256 "57cf2b5eee0f694374f3efde616ad4ac4a1d576c9d164ddf1d7f8aa63e46f6d3"

  url "https://github.com/jcsalterego/Sky.app/releases/download/#{version}/Sky.#{version}.dmg"
  name "Sky"
  desc "Bluesky Social client"
  homepage "https://github.com/jcsalterego/Sky.app"

  depends_on macos: :sonoma

  app "Sky.app"

  zap trash: [
    "~/Library/Application Scripts/jcsalterego.Sky",
    "~/Library/Containers/jcsalterego.Sky",
  ]
end
