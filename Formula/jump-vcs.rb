class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"
  version "20261128163543"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261128163543/jp-macos-arm64.tar.gz"
    sha256 "b5fcb86942fdb2d3a65ff408db0fab2ab5f3ec39ff989d35058096c7f72d24ca"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261128163543/jp-linux-arm64.tar.gz"
      sha256 "508822bf501f716f7a790be0bf769fbd4d0b9f7c8ac9ee96d7bfc55d600a04e3"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261128163543/jp-linux-amd64.tar.gz"
      sha256 "62f6f4000eead42fdbd9036e8aa8eb5eae1ffc1a2773e425c64f4739639dcc48"
    end
  end

  def install
    bin.install "jp"
  end
end
