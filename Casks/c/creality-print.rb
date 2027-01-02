cask "creality-print" do
  version "8.0.0.7738"
  sha256 "323decc9968cd1ac1b2911efa44f816a13813b76b94d1028a83a701adc69a6a0"

  release_tag = version.csv.second || version.major_minor_patch
  url "https://github.com/CrealityOfficial/CrealityPrint/releases/download/v#{release_tag}/CrealityPrint-#{version.csv.first}-macx-universal-Release.dmg"
  name "Creality Print"
  desc "Slicer and cloud services for some Creality FDM 3D printers"
  homepage "https://www.creality.com/pages/download-software"

  livecheck do
    url :url
    regex(%r{/v?(\d+(?:\.\d+)+)/CrealityPrint[._-]v?(\d+(?:\.\d+)+)[._-]macx[._-]universal[._-]Release\.dmg}i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["browser_download_url"]&.match(regex)
        next unless match

        if Version.new(match[2]).major_minor_patch.to_s == match[1]
          match[2]
        else
          "#{match[2]},#{match[1]}"
        end
      end
    end
  end

  depends_on :macos

  app "Creality Print.app"

  uninstall launchctl: "application.com.creality.crealityprint.*"

  zap trash: [
    "~/Library/Application Support/Creality",
    "~/Library/Caches/com.creality.crealityprint",
    "~/Library/Caches/Creality",
    "~/Library/Preferences/com.creality.crealityprint.plist",
    "~/Library/Saved Application State/com.creality.crealityprint.savedState",
    "~/Library/WebKit/com.creality.crealityprint",
  ]
end
