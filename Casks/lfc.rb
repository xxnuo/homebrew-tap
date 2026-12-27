cask "lfc" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.7-5"
  sha256 arm:   "b98619c2d8e8e9f806e5509e356c112e1692db03ec0c1089448d08212d2c1fbe",
         intel: "710425ee510242faa6da8c812e630f3a8bf40c785e4800d5e04911bf0451fe7b"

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
