class Ttybeam < Formula
  desc "Remote terminal workspace in the browser"
  homepage "https://ttybeam.pages.dev"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/tigerroarm/ttybeam/releases/download/v0.2.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "624d9371951520517e8ad449a50f52207ded2155243dac082552bb549a79c0a0"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.2.0/ttybeam_0.2.0_darwin_arm64.tar.gz"
      sha256 "f689152cbada529996339e7416f2b5d7911be467a0cd0efe13d60b2a3e196b45"
    else
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.2.0/ttybeam_0.2.0_darwin_amd64.tar.gz"
      sha256 "286ea8def84b07faa1493f2d9b13bf8ac727bf89de4261d9270060a08a7426e7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.2.0/ttybeam_0.2.0_linux_arm64.tar.gz"
      sha256 "a9f14e264778a6202c5de7365b30221b178eaed08334a8535f4b4430456ea100"
    else
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.2.0/ttybeam_0.2.0_linux_amd64.tar.gz"
      sha256 "905d3efec1755e31440c32b8b851868abb882969787984ec3912c5f1c839b1d8"
    end
  end

  def install
    bin.install "ttybeam"
  end

  test do
    assert_match "TTYBeam 0.2.0", shell_output("#{bin}/ttybeam --version")
  end
end
