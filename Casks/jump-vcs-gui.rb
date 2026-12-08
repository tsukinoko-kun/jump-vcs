cask "jump-vcs-gui" do
  version "0.6.0"
  sha256 "20c2ae70d251dde6769d953f1985158f2d09ee4b6b6846aa0fe18b1b040c542d"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.6.0/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
