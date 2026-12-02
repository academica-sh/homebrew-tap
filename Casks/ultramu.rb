cask "ultramu" do
  arch arm: "arm64"

  version "0.2.2"
  sha256 "83afda95d4b6ef6d9cba43097af4f3250d4d885c6f4aa00455f19682ee314e03"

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
