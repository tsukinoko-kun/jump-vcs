cask "jump-vcs-gui" do
  version "0.2.1"
  sha256 "459c17650725b657464cccdf028161b24010eb0870c0147748542ffa497e43d5"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.2.1/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
