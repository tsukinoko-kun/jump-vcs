class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"
  version "0.7.1"
  version_scheme 1

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.7.1/jp-macos-arm64.tar.gz"
    sha256 "a7e3d488c2b8b160a6304dd97bce7a8577237f6a625468a9aeddf459e6c31605"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.7.1/jp-linux-arm64.tar.gz"
      sha256 "999d587812a011a7eaa576bfe8a4f842bdec5f9013a93b2d5edaa637816072c0"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.7.1/jp-linux-amd64.tar.gz"
      sha256 "18a0de00e8d819af8002b0b8440b0459ab26b0964f3b73ea27286dd05a636150"
    end
  end

  def install
    bin.install "jp"
  end
end
