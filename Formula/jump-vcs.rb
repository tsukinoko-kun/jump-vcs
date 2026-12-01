class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"
  version "0.1.0"
  version_scheme 1

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.1.0/jp-macos-arm64.tar.gz"
    sha256 "b84543e66069bb231e4816e344a0599c8d806fc1bc5c9fead22b1c7ba9df68a1"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.1.0/jp-linux-arm64.tar.gz"
      sha256 "73022cea6e1c9f8427b9e968b08f90b6e25c74f1aa983b0960e132804d49e3ab"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.1.0/jp-linux-amd64.tar.gz"
      sha256 "a0084cbd0b8725b1210c8d5f7ec04cef4976f2c6bbaa5ee4769028cb13c53f2b"
    end
  end

  def install
    bin.install "jp"
  end
end
