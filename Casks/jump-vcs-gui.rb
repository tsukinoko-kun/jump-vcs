cask "jump-vcs-gui" do
  version "20261128163543"
  sha256 "d9cc8743b82b1747ae3f668db8bad2cebfc1fbbd5fcb6e5fbb82b61d09447573"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261128163543/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
