cask "floatcode" do
  version "1.5.0-alpha"
  sha256 "fa391fb2e4e3bc1c4a35610416c22cf2bfb027ce138503898043d58ac1c143d4"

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
