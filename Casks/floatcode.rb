cask "floatcode" do
  version "1.9.0-alpha"
  sha256 "7a9100cf6e68f80a82fec86f38f08dd0a9b8a0f77053dca6d1766ff7c588df8d"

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
