cask "jump-vcs-gui" do
  version "0.5.0"
  sha256 "386f0c7672652e91900f7932bfcd7bf8a57bc3f46ef0b33f7dee5c41c1ff1497"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.5.0/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
