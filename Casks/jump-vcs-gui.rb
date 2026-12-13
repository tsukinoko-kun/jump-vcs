cask "jump-vcs-gui" do
  version "0.7.0"
  sha256 "54326d46bbc7f55a47b4dfd3c0908cacc9bb60c0221b56b8a47914ed5216c3cf"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.7.0/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
