cask "ziplark" do
  version "0.7.0"
  sha256 "b336d571a5bb29168ea25728ac31d3927e2d7637773818f27599160ceb8ddd40"

  url "https://github.com/zhitongblog/ziplark/releases/download/v#{version}/Ziplark-v#{version}-macos-universal.dmg"
  name "Ziplark"
  desc "Free, fast, cross-platform archiver (ZIP, RAR, 7z, tar, zstd, lz4, ISO, PKG)"
  homepage "https://ziplark.com"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Ziplark.app"

  zap trash: [
    "~/Library/Application Support/app.ziplark.desktop",
    "~/Library/Caches/app.ziplark.desktop",
    "~/Library/Preferences/app.ziplark.desktop.plist",
  ]
end
