class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"
  version "0.8.0"
  version_scheme 1

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.8.0/jp-macos-arm64.tar.gz"
    sha256 "dedc8fadd2c844ec8d5175a9ea17e63c05f48150500e37fed3366bd78ce8ce58"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.8.0/jp-linux-arm64.tar.gz"
      sha256 "59a2fa1ff665b00ffe8c6b015374a879cb34741d9cfebcf63b12427fd1ec2fd6"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.8.0/jp-linux-amd64.tar.gz"
      sha256 "0f6e0dac2d8a8ca62d56f89a9ef58bc7d386726fe72d0dbf67b90ce5680a8de6"
    end
  end

  def install
    bin.install "jp"
  end
end
