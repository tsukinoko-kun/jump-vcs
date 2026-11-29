cask "jump-vcs-gui" do
  version "20261129022530"
  sha256 "62625079d916cbd25ccc73073bf2af4066ef9a5029fc3d9906bcd212c4486171"

  url "https://github.com/tsukinoko-kun/jump-vcs/releases/download/20261129022530/Jump-macos-arm64.dmg"
  name "Jump"
  desc "Desktop client for the Jump version control system"
  homepage "https://codeberg.org/tsukinoko-kun/jump"

  depends_on arch: :arm64

  app "Jump.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Jump.app"]
  end
end
