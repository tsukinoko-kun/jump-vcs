class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"
  version "0.7.0"
  version_scheme 1

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.7.0/jp-macos-arm64.tar.gz"
    sha256 "d460297a04ec6b8108e5bbf2ac4145c6101e618dce5c704c613df7341babe93d"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.7.0/jp-linux-arm64.tar.gz"
      sha256 "c8df2ef152e459b448d968fae6f6869f7d962aca34e433687732f62c20bee1e3"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.7.0/jp-linux-amd64.tar.gz"
      sha256 "e2aaec4d869c46b3770ee2950ab13d0a9eecfeef25ebabaff80b623a684574a3"
    end
  end

  def install
    bin.install "jp"
  end
end
