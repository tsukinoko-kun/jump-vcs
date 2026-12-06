class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"
  version "0.4.0"
  version_scheme 1

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.4.0/jp-macos-arm64.tar.gz"
    sha256 "861241ee683f849de004cd0fa96df3ba0c22afd2114a2c118cfd05f1501735a3"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.4.0/jp-linux-arm64.tar.gz"
      sha256 "a683ecc0910ad37486408a8384d635ef731884a9c8088503516d5a85ed64842e"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.4.0/jp-linux-amd64.tar.gz"
      sha256 "6a85b2a93f7c61042126dfadd791f7463ef199eb03d737b829d498b48d11dc5f"
    end
  end

  def install
    bin.install "jp"
  end
end
