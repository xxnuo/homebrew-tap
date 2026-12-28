cask "lfc" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.7-7"
  sha256 arm:   "c1ee515b27f881e1987dae44dd724fb93f3f83a8737368285b6c28106c81d2f0",
         intel: "e5ab53f31462ab5114adf0d9d36149c4d6dd9b730b4e22d8edf7d321205e40e2"

  url "https://github.com/xxnuo/lfc/releases/download/v#{version}/lfc-#{version}-macos-#{arch}.dmg"
  name "LFC"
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
