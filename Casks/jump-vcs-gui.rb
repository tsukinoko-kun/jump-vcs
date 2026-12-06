cask "jump-vcs-gui" do
  version "0.4.0"
  sha256 "30f520f56316a256d7236942964b8bd2e146426f853e3519b927e14aed83bef0"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.4.0/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
