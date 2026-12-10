class Ttybeam < Formula
  desc "Remote terminal workspace in the browser"
  homepage "https://ttybeam.pages.dev"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "007b936797779a71b3feefa749de01ebf573fd681ae1e97ddf7ac110966335c4"
    sha256 cellar: :any_skip_relocation, tahoe:       "38864b5b4bd36e1818a6c7071ec50cdcabf28a044b9e39ee7619b0505460f89e"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.1/ttybeam_0.3.1_darwin_arm64.tar.gz"
      sha256 "e92e10d75875de0648837bd1ef13f549a075fc61d271802c6f79c02a78286ded"
    else
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.1/ttybeam_0.3.1_darwin_amd64.tar.gz"
      sha256 "deca6db0d32e1f3f9740bfff91112c62525845876bc265bfe513576ec739d2ff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.1/ttybeam_0.3.1_linux_arm64.tar.gz"
      sha256 "7ab20ccb856ca40d98a9d61262df022f6ed95e3828a523a0956445681939d074"
    else
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.1/ttybeam_0.3.1_linux_amd64.tar.gz"
      sha256 "413e5a4eb1269a3ba73b5f8a752e4eda82b1b30bd786aa3ab4584d91a0c939be"
    end
  end

  def install
    bin.install "ttybeam"
  end

  test do
    assert_match "TTYBeam 0.3.1", shell_output("#{bin}/ttybeam --version")
  end
end
