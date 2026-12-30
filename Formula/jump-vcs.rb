class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"
  version "0.9.0"
  version_scheme 1

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.9.0/jp-macos-arm64.tar.gz"
    sha256 "59cd6bdd0ebaad740be51851e9006c7bc03517d6926b69d4faa288d6d03cb57e"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.9.0/jp-linux-arm64.tar.gz"
      sha256 "1bfd1644657228b5ce1258288611bbe6ea4f5556d9dbb3fcce0839f601dcc573"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.9.0/jp-linux-amd64.tar.gz"
      sha256 "ab1abfb9c7c0c89f1bbab6a65429a9e69315e550268ddf42b261478fecc24d81"
    end
  end

  def install
    bin.install "jp"
  end
end
