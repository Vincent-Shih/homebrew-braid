# Homebrew cask for Braid: https://github.com/Vincent-Shih/braid
# Template: scripts/update-tap.sh fills in the version and checksum and pushes it to the tap.
cask "braid" do
  version "0.6.4"
  sha256 "101bae73900aed17298998f5ba88a964bb7a6e5c05d5df5bc19270ec00eb31d4"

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
