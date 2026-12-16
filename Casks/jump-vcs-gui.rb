cask "jump-vcs-gui" do
  version "0.7.1"
  sha256 "fa40aeb9d2bf8b69c163df97899e8c7f44ec752c89e184b9d7cf4d960aa87e0b"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/v0.7.1/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://jump.frankmayer.dev/r/jump_vcs"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
