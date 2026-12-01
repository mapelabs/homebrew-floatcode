cask "floatcode" do
  version "1.1.3-alpha"
  sha256 "dc022a45c723d0fffd4e9c0efe684ffcecafdf1aeda1777816bd36638d65c116"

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
