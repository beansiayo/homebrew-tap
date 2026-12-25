cask "sfmbar" do
  version "1.1.9"
  sha256 "add5e25e3811400c3d6b0e5df2006bce8082ebd86947fa11b4463f693cc6175c"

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
