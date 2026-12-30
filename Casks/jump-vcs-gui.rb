cask "jump-vcs-gui" do
  version "0.9.0"
  sha256 "30e0fda329f2f30cbd96eb7d1c3f662590de46b6da1b4118c0d13f2483b87e63"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.9.0/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
