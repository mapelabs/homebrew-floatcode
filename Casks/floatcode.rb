cask "floatcode" do
  version "1.8.1-alpha"
  sha256 "2a69a6fe0bff37f14c8f8416c773c2f1b7d948cbde81a4dce8d2bdb9b33b215e"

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
