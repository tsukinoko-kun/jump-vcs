class JumpVcs < Formula
  desc "Centralized version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"
  version "0.5.0"
  version_scheme 1

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.5.0/jp-macos-arm64.tar.gz"
    sha256 "5db47525b4f714ad0fe127d8ea1e5bf8f8bf99909d2f9a22bd6fa03f498f2595"
  end

  on_linux do
    on_arm do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.5.0/jp-linux-arm64.tar.gz"
      sha256 "b1105fa5afdd3c6f1a17f96b02637f82ad72c5432cabd16816d28d6548577ee7"
    end
    on_intel do
      url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.5.0/jp-linux-amd64.tar.gz"
      sha256 "5cbdfaa92677925e06094e13ea673eca992cc888090cccc05b2d29111172f652"
    end
  end

  def install
    bin.install "jp"
  end
end
