cask "font-sarasa-gothic" do
  version "1.0.45"
  sha256 "e36d0850ae6eaac5382ddf901ebe9a377388a506d4bb01de770beb3df032b6dd"

  url "https://github.com/be5invis/Sarasa-Gothic/releases/download/v#{version}/Sarasa-SuperTTC-#{version}.7z"
  name "Sarasa Gothic"
  name "更纱黑体"
  name "更紗黑體"
  name "更紗ゴシック"
  name "사라사고딕"
  desc "Sans serif and coding typefaces for Chinese, Japanese and Korean"
  homepage "https://github.com/be5invis/Sarasa-Gothic"

  font "Sarasa-SuperTTC.ttc"

  zap :not_required
end
