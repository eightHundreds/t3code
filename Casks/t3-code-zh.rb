cask "t3-code-zh" do
  version "0.1.13.zh.1"
  sha256 "dd7666fc982ebe78fb7f144bfc29fedd433692989687368fbc76fa5857ed0e5f"

  url "https://github.com/eightHundreds/t3code/releases/download/v#{version}/T3-Code-#{version}-universal.dmg"
  name "T3 Code 中文版"
  desc "Coding agent desktop app with a Simplified Chinese interface"
  homepage "https://github.com/eightHundreds/t3code"

  app "T3 Code (Beta).app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/T3 Code (Beta).app"]
  end
end
