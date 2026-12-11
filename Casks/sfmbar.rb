cask "sfmbar" do
  version "1.1.3"
  sha256 "a81828fe06da9e26c563b6ba0ec2c6f5ca3eb0261400498f7b51ae4db0f46b2c"

  url "https://github.com/beansiayo/SFMBar/releases/download/v#{version}/SFMBar-#{version}-macos-universal.zip"
  name "SFMBar"
  desc "Minimalist native macOS menu bar client for sing-box"
  homepage "https://github.com/beansiayo/SFMBar"

  depends_on macos: :ventura

  app "SFMBar.app"

  caveats <<~EOS
    SFMBar is not notarized by Apple. If macOS blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/SFMBar.app

    Then right-click the SFMBar menu bar icon and choose "安装并开启原生内核…"
    (sing-box kernel is bundled inside SFMBar.app — no Homebrew formula needed).
  EOS

  zap trash: [
    "~/Library/Application Support/SFMBar",
    "~/Library/Preferences/io.sfmbar.app.plist",
  ]
end
