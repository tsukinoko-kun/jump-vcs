class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"
  version "0.6.0"
  version_scheme 1

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.6.0/jp-macos-arm64.tar.gz"
    sha256 "ca49d69a2cf0f53e8ea9d74e8f1cd5e37369d58156e5a388e2389b6c255ac979"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.6.0/jp-linux-arm64.tar.gz"
      sha256 "7a0b11eafdf8debb3b566aba6962a0109cf9a587229dcbfa2963aaadafd4bcf4"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.6.0/jp-linux-amd64.tar.gz"
      sha256 "56f8523b313dc8ae22a165dc5e4438709d12ea420b79157dfc30db7b3abcf76f"
    end
  end

  def install
    bin.install "jp"
  end
end
