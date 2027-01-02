cask "font-sketchybar-app-font" do
  version "3.0.62"
  sha256 "64cf9c61fa86876e856548c2fd181a32f8b57b6da7a85eb6a643bb7185828d1e"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
