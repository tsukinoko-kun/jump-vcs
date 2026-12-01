cask "jump-vcs-gui" do
  version "0.1.0"
  sha256 "6ce4f82c9af510ad80f9492e34c6f830cb69e0bff8391ed8e9e46aedc9031dd8"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.1.0/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
