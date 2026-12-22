class Ttybeam < Formula
  desc "Remote terminal workspace in the browser"
  homepage "https://ttybeam.pages.dev"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "5c11cf7c7277059734fadc8ef147276c02c05a1c5a884b038751575e7b8ea463"
    sha256 cellar: :any_skip_relocation, tahoe:       "c977219fbaa6dce5d082862f3175be7c81811bcd4d0bf5eaad3895d575ac766a"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.4/ttybeam_0.3.4_darwin_arm64.tar.gz"
      sha256 "5e07928a406464b2c33dbc0c400d4a51533fd5abe664bf4691e242492c13f031"
    else
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.4/ttybeam_0.3.4_darwin_amd64.tar.gz"
      sha256 "54f5d4bc5ab47f3b76357095e387bf548b30c90923c32082f9bf9a2009c87b87"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.4/ttybeam_0.3.4_linux_arm64.tar.gz"
      sha256 "e562774fcb0a3b3c0c49a63883676c0e6a0e31319d7133e08c59e096374239a2"
    else
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.4/ttybeam_0.3.4_linux_amd64.tar.gz"
      sha256 "2a289e0dbd138a1bf2e78e62949b0ae19eca3af154c7cfc626f0869704cfe6da"
    end
  end

  def install
    bin.install "ttybeam"
  end

  test do
    assert_match "TTYBeam 0.3.4", shell_output("#{bin}/ttybeam --version")
  end
end
