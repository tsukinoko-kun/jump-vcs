class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"
  version "20261129173530"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261129173530/jp-macos-arm64.tar.gz"
    sha256 "2877b81f9a3b6dac2b9c894d26c2f89183a5d0eb2365f6cab32678fe9fd2652a"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261129173530/jp-linux-arm64.tar.gz"
      sha256 "1d101fb98c0c486181078d7d29540edf5df0738e8f18e2c58898a48acd9eba99"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261129173530/jp-linux-amd64.tar.gz"
      sha256 "d7c003adad8d729e32052edb6c0494975a99f9e507179a7590e6e5554c192092"
    end
  end

  def install
    bin.install "jp"
  end
end
