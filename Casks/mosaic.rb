# The cask for onsi/homebrew-tap. scripts/release.sh fills in the version and checksum
# and pushes it to the tap as Casks/mosaic.rb; edit this copy, never the tap's.
cask "mosaic" do
  version "2.0.0"
  sha256 "24acd328704761b45bcae39b2f01039149bce5c8e00f26bc0e5067aa5bc0b053"

  url "https://github.com/onsi/mosaic/releases/download/v#{version}/Mosaic-#{version}.zip"
  name "Mosaic"
  desc "Keyboard shortcuts that move and resize windows"
  homepage "https://github.com/onsi/mosaic"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Mosaic.app"

  uninstall quit:       "com.onsi.mosaic",
            login_item: "Mosaic"

  zap trash: "~/Library/Preferences/com.onsi.mosaic.plist"
end
