cask "floatcode" do
  version "1.8.0-alpha"
  sha256 "493176af0df7251de8dc97e4c9acb5dcd419dfdc6d1723e5a15d4189474624ea"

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
