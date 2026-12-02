cask "ultramu" do
  arch arm: "arm64"

  version "0.2.1"
  sha256 "0f272384ab0f5890d7e5ccd55d1a9d6ee2b910dfe571e35886e100e7c1a74c02"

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
