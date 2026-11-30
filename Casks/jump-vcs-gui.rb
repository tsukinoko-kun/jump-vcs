cask "jump-vcs-gui" do
  version "0.0.1"
  sha256 "18964d68d5b19a0f7c2a0cbcc9d16a1da1f187d5874cae7af3f1c6e0757052bf"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.0.1/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
