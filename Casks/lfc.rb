cask "lfc" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.7-4"
  sha256 arm:   "fee8c81e4f2368901a8975ca7a2948ff89b77395f8abc45bfa6938cffd38e009",
         intel: "e17d667fc3ec8f415a86d61a419aefd0ea1d6b63c764667907da6a47795201fc"

  url "https://github.com/xxnuo/lfc/releases/download/v#{version}/lfc-#{version}-macos-#{arch}.dmg"
  name "lfc"
  desc "Multi-platform proxy client based on Concord with built-in LazyCat support"
  homepage "https://github.com/xxnuo/lfc"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-\d+)?)$/i)
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "lfc.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/lfc.app"], must_succeed: false
  end

  uninstall quit: "com.lfc"

  zap trash: [
    "~/Library/Application Support/com.lfc",
    "~/Library/Caches/com.lfc",
    "~/Library/Preferences/com.lfc.plist",
    "~/Library/Saved Application State/com.lfc.savedState",
  ]
end
