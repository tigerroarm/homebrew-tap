class Ttybeam < Formula
  desc "Share the terminal, not the screen"
  homepage "https://ttybeam.pages.dev"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.1.0/ttybeam_0.1.0_darwin_arm64.tar.gz"
      sha256 "7097077f7cc5ae20e45f993e6df3276056ebf47edd7b087cf29688c736475ffa"
    else
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.1.0/ttybeam_0.1.0_darwin_amd64.tar.gz"
      sha256 "bd553c16150b62eedd8b28e769e1cb75e03bb4d9e738107a8c9242c96624ab68"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.1.0/ttybeam_0.1.0_linux_arm64.tar.gz"
      sha256 "05a0b173e6fe0fa08439f9a9ff3b33b9ca938d58523ffc622a2d67697d14be4a"
    else
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.1.0/ttybeam_0.1.0_linux_amd64.tar.gz"
      sha256 "6203c7ab7462c7b840cb589ab77bc26a62fb099edeaa5ddbd279579de10d7583"
    end
  end

  def install
    bin.install "ttybeam"
  end

  test do
    assert_match "TTYBeam 0.1.0", shell_output("#{bin}/ttybeam --version")
  end
end
