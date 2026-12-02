class Ultramu < Formula
  desc "UltraKernel hardware-matched local runner for Inkling 2 Mini μLTRA"
  homepage "https://ultra.mu"
  version "0.2.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://github.com/academica-sh/ultramu/releases/download/v#{version}/ultramu-darwin-arm64.tar.gz"
      sha256 "45c66221592ee10406e7b2b84ce20813b62becd3a3ffac303974c9f0a10d7e0d"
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
