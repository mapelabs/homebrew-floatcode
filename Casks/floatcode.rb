cask "floatcode" do
  version "1.2.2-alpha"
  sha256 "87176ffa82da700b33ae452a576a6996c20ba7e1ef7c8bc0bf722f69300a80d5"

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
