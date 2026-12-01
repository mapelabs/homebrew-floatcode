cask "floatcode" do
  version "1.2.1-alpha"
  sha256 "1bfe91a89b14bfe65d648d375c49f6c623f8433d79d68bb8348c2290d2119828"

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
