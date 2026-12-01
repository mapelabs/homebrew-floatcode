cask "floatcode" do
  version "1.3.0-alpha"
  sha256 "a27b32a436c5bda6ff058a104e3fa27a1ea0ddd48aeb84c2c168aaf21c8387f5"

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
