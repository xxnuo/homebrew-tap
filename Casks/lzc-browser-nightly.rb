cask "lzc-browser-nightly" do
  arch arm: "arm64", intel: "x64"

  version "1.0.9"
  sha256 arm:   "a12e0d7e30890daa69e76d3bae674b34af51f9c37778015fa122a92b71f149e1",
         intel: "b68df66fef4a8723ed4a1aef650ae783a99b6bc8d0798222bcb89f52411e80b5"

  url "https://dl.lazycat.cloud/lzc-browser/releases/nightly/#{version}/mac-#{arch}/lzc-browser-#{version}-nightly-mac-#{arch}.dmg"
  name "LazyCat Browser Nightly"
  desc "Web browser built on Chromium and Brave with LazyCat integration (Nightly)"
  homepage "https://lazycat.cloud/"

  livecheck do
    url "https://dl.lazycat.cloud/lzc-browser/latest/nightly/mac-#{arch}.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "LazyCat Browser Nightly.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/LazyCat Browser Nightly.app"],
        must_succeed: false
  end

  uninstall quit: "cloud.lazycat.browser.nightly"

  zap trash: [
    "~/Library/Application Support/LazyCat/LazyCat-Browser-Nightly",
    "~/Library/Caches/LazyCat/LazyCat-Browser-Nightly",
    "~/Library/Preferences/cloud.lazycat.browser.nightly.plist",
    "~/Library/Saved Application State/cloud.lazycat.browser.nightly.savedState",
  ]
end
