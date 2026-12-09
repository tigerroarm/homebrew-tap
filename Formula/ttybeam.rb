class Ttybeam < Formula
  desc "Remote terminal workspace in the browser"
  homepage "https://ttybeam.pages.dev"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "0fc086dc4344d5c92717f5e1276f4628352cfd335c6adf16d98141e96137dca0"
    sha256 cellar: :any_skip_relocation, tahoe:       "9cbe8070c7b62613c1efebf7855a6f85c72c65cfdc1fc6893d70112d5f1b881e"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.0/ttybeam_0.3.0_darwin_arm64.tar.gz"
      sha256 "77fd63cd1e41ef16ee4f82856b98a397668609d7668047776ac9c6fa9dd9ab17"
    else
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.0/ttybeam_0.3.0_darwin_amd64.tar.gz"
      sha256 "da61379b16657b8587709653a79387fcfdf60dbc5d063a0ce2b0eb88c2e41f6a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.0/ttybeam_0.3.0_linux_arm64.tar.gz"
      sha256 "aacd18e8969a04fd32687d77e6d924010ba6eac08cdf183f644c85876b187d1c"
    else
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.0/ttybeam_0.3.0_linux_amd64.tar.gz"
      sha256 "e5f2b3876aa59029be1af379f458a35ea543009d32e1de6f2028b6b6f4e09f08"
    end
  end

  def install
    bin.install "ttybeam"
  end

  test do
    assert_match "TTYBeam 0.3.0", shell_output("#{bin}/ttybeam --version")
  end
end
