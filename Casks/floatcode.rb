cask "floatcode" do
  version "1.6.0-alpha"
  sha256 "1c737f80051447843d5d6e545c2ccbcdd2f15b65de83630a9b69d4ccd16454b5"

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
