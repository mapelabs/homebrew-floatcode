cask "floatcode" do
  version "1.2.4-alpha"
  sha256 "ad6374b59e4430c6d1d7ab6e39aafa3e869c4dac0233a2fdc2640f4066027e5e"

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
