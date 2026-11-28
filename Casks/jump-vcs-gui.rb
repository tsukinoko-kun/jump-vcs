cask "jump-vcs-gui" do
  version "20261128172858"
  sha256 "82ac8e2144d9096e72d1808dccde3644f9ff99cbe2d581963e4fa6f5e7f13a0d"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261128172858/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
