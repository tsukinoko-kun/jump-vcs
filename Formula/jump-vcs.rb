class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"
  version "20261130130805"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261130130805/jp-macos-arm64.tar.gz"
    sha256 "7fbac2be7f692936c46bd504bb8bf7b445431f15c07d2427c19f07ab5f2a4b5d"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261130130805/jp-linux-arm64.tar.gz"
      sha256 "77c5eb8ecf499e1cb91789452fede2e0104afc074826c6d4634abe1669b32d4e"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261130130805/jp-linux-amd64.tar.gz"
      sha256 "2d95225790a782006e0e8f6bd94e7d066ac60870f6fa019a6ca3219bbc096568"
    end
  end

  def install
    bin.install "jp"
  end
end
