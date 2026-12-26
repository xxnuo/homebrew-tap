cask "lfc" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.7-2"
  sha256 arm:   "5c1b3ef46f158d3bf0c43233279c4f77445ad625b5584e2fc5e954272b9ea387",
         intel: "2978d66fdd708c46a001ce51c1e67d6488a8d43bb1b90bf42df0869307a7ac61"

  url "https://github.com/xxnuo/lfc/releases/download/v#{version}/lfc-#{version}-macos-#{arch}.dmg"
  name "lfc"
  desc "Multi-platform proxy client based on Concord with built-in LazyCat support"
  homepage "https://github.com/xxnuo/lfc"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-\d+)?)$/i)
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "lfc.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/lfc.app"],
                   must_succeed: false
  end

  uninstall quit: "com.lfc"

  zap trash: [
    "~/Library/Application Support/com.lfc",
    "~/Library/Caches/com.lfc",
    "~/Library/Preferences/com.lfc.plist",
    "~/Library/Saved Application State/com.lfc.savedState",
  ]
end
