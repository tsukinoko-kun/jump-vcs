class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"
  version "20261128223745"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261128223745/jp-macos-arm64.tar.gz"
    sha256 "7aecebd2d4fcfcfa86db622921e143d9bf7d8548aafe093070afcf1ed07df5ae"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261128223745/jp-linux-arm64.tar.gz"
      sha256 "c6760431f406300cb91bea5eecf8b94df71582aab4ff98daffce591b93fd911a"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261128223745/jp-linux-amd64.tar.gz"
      sha256 "e16bf440d6c11cae026278fcf71d223ef49ea2d9499a783da8f8b6e572c5eb18"
    end
  end

  def install
    bin.install "jp"
  end
end
