class Ultramu < Formula
  desc "UltraKernel hardware-matched local runner for Inkling 2 Mini μLTRA"
  homepage "https://ultra.mu"
  version "0.2.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://github.com/academica-sh/ultramu/releases/download/v#{version}/ultramu-darwin-arm64.tar.gz"
      sha256 "ef26c396151d6d12a37482adcea0abcc6bd6c7b831c7f65ecc3b6d60f90c649f"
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
