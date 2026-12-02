cask "ultramu" do
  arch arm: "arm64"

  version "0.2.0"
  sha256 "195f9d4e9401464c3fada5f249c35eb6d0ce4b69a011091ebf463dcb0e4f557e"

  url "https://github.com/academica-sh/ultramu/releases/download/v#{version}/UltraMu-#{arch}.dmg"
  name "UltraMu"
  desc "UltraKernel companion app and CLI for Inkling 2 Mini μLTRA"
  homepage "https://ultra.mu"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "UltraMu.app"
  binary "#{appdir}/UltraMu.app/Contents/MacOS/ultramu"

  zap trash: "~/.ultramu"
end
