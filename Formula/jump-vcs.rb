class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"
  version "20261129022530"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261129022530/jp-macos-arm64.tar.gz"
    sha256 "05f73c43ec9b968ab881432ebdfe47278e0868c030ee05e26c79ce1e7717f97a"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261129022530/jp-linux-arm64.tar.gz"
      sha256 "d033a16233c93455aa6922e24971fdb6f65d3366233396df0673dd49720b6f80"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261129022530/jp-linux-amd64.tar.gz"
      sha256 "256e38989c5c2bfcf4b5841a5c4382c9828b6462a79f932d225a513910a368c8"
    end
  end

  def install
    bin.install "jp"
  end
end
