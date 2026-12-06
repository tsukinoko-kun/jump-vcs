cask "jump-vcs-gui" do
  version "0.3.0"
  sha256 "a25ffb2dd7446ef560929fd81f4213b086801e0d7f06972537a5c8e4df6f1452"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.3.0/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
