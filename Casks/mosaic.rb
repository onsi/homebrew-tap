# The cask for onsi/homebrew-tap. scripts/release.sh fills in the version and checksum
# and pushes it to the tap as Casks/mosaic.rb; edit this copy, never the tap's.
cask "mosaic" do
  version "3.1.0"
  sha256 "116fccdf16713cd255bb27c588c7070656dc7fbb034aeb6415694bc2d9b3a1a2"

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
