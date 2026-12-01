cask "floatcode" do
  version "1.1.2-alpha"
  sha256 "fdf102d8fe1245a91398f7dda1bfc7088b3402fd361d12f453ae593360501fc0"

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
