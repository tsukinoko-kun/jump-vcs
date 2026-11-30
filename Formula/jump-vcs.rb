class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"
  version "0.0.1"
  version_scheme 1

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.0.1/jp-macos-arm64.tar.gz"
    sha256 "08a22c97efde818179716a8124a07af7619d63c7c9843297b1d0c4387f2deb96"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.0.1/jp-linux-arm64.tar.gz"
      sha256 "230c2f07c949ff422a8a615e45bc63c257203085b8af0b883a147856666cd9d5"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.0.1/jp-linux-amd64.tar.gz"
      sha256 "59b24960598026ad0a685e2b3168bd8081b07cd33207ee6cf396e69ca251f552"
    end
  end

  def install
    bin.install "jp"
  end
end
