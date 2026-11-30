cask "floatcode" do
  version "1.1.0-alpha"
  sha256 "68ac37cad9d52ac7a37a96be17ec9eaa8d2910026450269cf9a254c5102f2ade"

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
