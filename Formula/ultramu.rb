class Ultramu < Formula
  desc "UltraKernel 1.1 hardware-matched local runner for Inkling 2 Mini μLTRA"
  homepage "https://academica.sh/ultrakernel"
  version "1.1.0"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://github.com/academica-sh/ultramu/releases/download/v#{version}/ultramu-darwin-arm64.tar.gz"
      sha256 "5ae5fd9f4f2b1ca66a2fa3a39ad192a6b7da21798f6871f7b46d6ac2721c954c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/academica-sh/ultramu/releases/download/v#{version}/ultramu-linux-x64.tar.gz"
      sha256 "REPLACE_WITH_LINUX_X64_SHA256"
    end
  end

  def install
    libexec.install "ultramu"
    libexec.install "libultrakernel.dylib" if OS.mac?
    libexec.install "libultrakernel.so" if OS.linux?
    libexec.install "ultrakernel.ukpack" if File.exist?("ultrakernel.ukpack")
    bin.install_symlink libexec/"ultramu"
  end

  test do
    assert_match "Inkling 2 Mini", shell_output("#{bin}/ultramu detect")
  end
end
