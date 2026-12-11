class Ttybeam < Formula
  desc "Remote terminal workspace in the browser"
  homepage "https://ttybeam.pages.dev"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "0dbbb75240bf72ed02936e82d531587304badce926d86b72bce2e238c0065118"
    sha256 cellar: :any_skip_relocation, tahoe:       "ff5f978a7434411c9167e2125d53bb865817f34315e0945a7bb0481983e14b39"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.2/ttybeam_0.3.2_darwin_arm64.tar.gz"
      sha256 "08c910af50ebf216168ef6c9b0a499ec7e86c18373cc8bff938bff1b15c2402e"
    else
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.2/ttybeam_0.3.2_darwin_amd64.tar.gz"
      sha256 "c4b197fcbae3a2c21d71a1b7da5e520bee9b50338274b2eec4cd0da4c5dc681b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.2/ttybeam_0.3.2_linux_arm64.tar.gz"
      sha256 "14b4446b6e36fb5edd53c808ae39c27c70b6897baf85265200e265b4c40cdfcc"
    else
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.2/ttybeam_0.3.2_linux_amd64.tar.gz"
      sha256 "73c6b068816cafd08aa0a2cccc8316fd42822db6de51bcc7272f80081b65d535"
    end
  end

  def install
    bin.install "ttybeam"
  end

  test do
    assert_match "TTYBeam 0.3.2", shell_output("#{bin}/ttybeam --version")
  end
end
