cask "floatcode" do
  version "1.8.3-alpha"
  sha256 "2a31f503e22a8ca2d3b92ea24fdfff16a8ccbcdfd49ad1c92ad1d77b6e2ce072"

  url "https://storage.googleapis.com/floatcode.firebasestorage.app/releases/FloatCode.dmg"
  name "FloatCode"
  desc "Floating AI terminal that stays out of your way"
  homepage "https://floatcode.app"

  app "FloatCode.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/FloatCode.app"],
                   sudo: false
  end
end
