# Homebrew cask for Braid: https://github.com/Vincent-Shih/braid
# Template: scripts/update-tap.sh fills in the version and checksum and pushes it to the tap.
cask "braid" do
  version "0.1.1"
  sha256 "85c740e846bc7e64e85ba8b0c94bd2b7f2503267609c3a35416a50e5ac50184a"

  url "https://github.com/Vincent-Shih/braid/releases/download/v#{version}/Braid-#{version}-macos-universal.zip"
  name "Braid"
  desc "Fast native Git client with a colour-coded commit graph, built with Rust and GPUI"
  homepage "https://github.com/Vincent-Shih/braid"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "Braid.app"
  binary "#{appdir}/Braid.app/Contents/MacOS/braid"

  zap trash: "~/.config/braid"
end
