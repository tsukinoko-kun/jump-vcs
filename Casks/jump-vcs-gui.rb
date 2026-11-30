cask "jump-vcs-gui" do
  version "20261129173530"
  sha256 "ce27566b1597846c5a565a62f6340781cd105effef4bd3455af04719da86b917"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261129173530/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
