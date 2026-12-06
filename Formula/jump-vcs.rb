class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"
  version "0.3.0"
  version_scheme 1

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.3.0/jp-macos-arm64.tar.gz"
    sha256 "ac1b06d0ced20218bb6b7f7bcbd5d6e8211316b8f6111c95d845e4a13660ae9a"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.3.0/jp-linux-arm64.tar.gz"
      sha256 "5a0da9784096dbe00772111f3da4d4e8e246ce5ad2c139604ec21e9f9b3e77bc"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.3.0/jp-linux-amd64.tar.gz"
      sha256 "98449b57faca7bf8d73fd75501151f7af701eb4633899b8bcda884886ad6e46a"
    end
  end

  def install
    bin.install "jp"
  end
end
