cask "lzc-browser" do
  arch arm: "arm64", intel: "x64"

  version "1.0.9"
  sha256 arm:   "c54277ab2e10e225097bbdf36bbfc088a8d92a058abdbfd0d4810ae29512d21e",
         intel: "7ecebd77e4037e17eb4b28131b5c1eef147d70af5aff62f168dd3c99fa65d5ec"

  url "https://dl.lazycat.cloud/lzc-browser/releases/release/#{version}/mac-#{arch}/lzc-browser-#{version}-mac-#{arch}.dmg"
  name "LazyCat Browser"
  desc "Web browser built on Chromium and Brave with LazyCat integration"
  homepage "https://lazycat.cloud/"

  livecheck do
    url "https://dl.lazycat.cloud/lzc-browser/latest/release/mac-#{arch}.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "LazyCat Browser.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/LazyCat Browser.app"], must_succeed: false
  end

  uninstall quit: "cloud.lazycat.browser"

  zap trash: [
    "~/Library/Application Support/LazyCat/LazyCat-Browser",
    "~/Library/Caches/LazyCat/LazyCat-Browser",
    "~/Library/Preferences/cloud.lazycat.browser.plist",
    "~/Library/Saved Application State/cloud.lazycat.browser.savedState",
  ]
end
