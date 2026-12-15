cask "sfmbar" do
  version "1.1.6"
  sha256 "902f4592ea1fd918ea1e2388a7172457097cbb1f364ebaa3a269e532c4a441a0"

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
