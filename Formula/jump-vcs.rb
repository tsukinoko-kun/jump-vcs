class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"
  version "0.2.1"
  version_scheme 1

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.2.1/jp-macos-arm64.tar.gz"
    sha256 "802de55f00de16881553178390007d53b774551a2ff6f425ccca5834cdd78952"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.2.1/jp-linux-arm64.tar.gz"
      sha256 "3741e349a8082f4d1407c82a4468eac0f3c70cb3f22bef40457b13b9ef81403b"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.2.1/jp-linux-amd64.tar.gz"
      sha256 "d3fdd2c73eac931a2a32815eee04cf4e1b957bccd0e86974d5e39a221028377f"
    end
  end

  def install
    bin.install "jp"
  end
end
