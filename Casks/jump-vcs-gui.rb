cask "jump-vcs-gui" do
  version "0.8.0"
  sha256 "685deb6851c734433e8fa889aa0688a994b18aeea51344f13094a5f6b9b7465b"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.8.0/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
