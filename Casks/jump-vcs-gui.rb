cask "jump-vcs-gui" do
  version "20261128223745"
  sha256 "9ac9fe76cc213047c41b7733ff32b264d4dd92853cb7e713454ca800e63cf37c"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261128223745/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
