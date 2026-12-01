cask "floatcode" do
  version "1.2.0-alpha"
  sha256 "96e344c974bce3ca7b2f762a1f9f1c7c67f3be1c0499695b301b785d9a1fcfdb"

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
