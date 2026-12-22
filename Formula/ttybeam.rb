class Ttybeam < Formula
  desc "Remote terminal workspace in the browser"
  homepage "https://ttybeam.pages.dev"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "09884c390dbeecafcca4a85ac9eabe28e7d8809bb86a5d8d860ee80841431263"
    sha256 cellar: :any_skip_relocation, tahoe:       "847a9f80a15c1debc924b9ac9fb85ada1a6a800a836fdd09b454568c75fb3868"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.5/ttybeam_0.3.5_darwin_arm64.tar.gz"
      sha256 "ff8a8e87eb804952d44933e24198f36f2d7f7d4b819fea493406f577c5adf329"
    else
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.5/ttybeam_0.3.5_darwin_amd64.tar.gz"
      sha256 "dfa378047155d0b74188939ad995bf997227c2ac10d29ed32d68ec805772fd34"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.5/ttybeam_0.3.5_linux_arm64.tar.gz"
      sha256 "67cacebf308db7cf5e18e972be338b4c411c95f457aba39b054aebeb2fd30acc"
    else
      url "https://github.com/tigerroarm/ttybeam/releases/download/v0.3.5/ttybeam_0.3.5_linux_amd64.tar.gz"
      sha256 "37cc27dfed3e3de45e2dd59f409fe5e65aa7680a5df27881ca049232aea41557"
    end
  end

  def install
    bin.install "ttybeam"
  end

  test do
    assert_match "TTYBeam 0.3.5", shell_output("#{bin}/ttybeam --version")
  end
end
