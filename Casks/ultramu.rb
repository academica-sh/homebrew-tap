cask "ultramu" do
  arch arm: "arm64"

  version "1.1.0"
  sha256 "93e7ed5e04c7c939701740f82a104fa27935047130eed64e96f8dc0a8227940d"

  url "https://github.com/academica-sh/ultramu/releases/download/v#{version}/UltraMu-#{arch}.dmg"
  name "UltraMu"
  desc "UltraKernel 1.1 companion app and CLI for Inkling 2 Mini μLTRA"
  homepage "https://academica.sh/ultrakernel"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "UltraMu.app"
  binary "#{appdir}/UltraMu.app/Contents/MacOS/ultramu"

  zap trash: "~/.ultramu"
end
