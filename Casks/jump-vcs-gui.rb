cask "jump-vcs-gui" do
  version "20261130130805"
  sha256 "a93181062382de3d90caff6e68e488dce5e5757ea1afc611eb3aebf9439eed6c"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261130130805/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
