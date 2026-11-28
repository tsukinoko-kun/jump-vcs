class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"
  version "20261128172858"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261128172858/jp-macos-arm64.tar.gz"
    sha256 "2fd3f75f99e62b1a512bffd6da230158afd80010559acdfb8446c4f281bde7a3"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261128172858/jp-linux-arm64.tar.gz"
      sha256 "af7a5c3e9a475e79174910b153dc3361f755bcd5be66ba272871ecc98332b9ca"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261128172858/jp-linux-amd64.tar.gz"
      sha256 "9480c02483f40f8930157b16876f1fba726f1c1cc661c768cc950362163a1768"
    end
  end

  def install
    bin.install "jp"
  end
end
