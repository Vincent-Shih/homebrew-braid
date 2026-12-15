# Homebrew cask for Braid: https://github.com/Vincent-Shih/braid
# Template: scripts/update-tap.sh fills in the version and checksum and pushes it to the tap.
cask "braid" do
  version "0.6.2"
  sha256 "de0fa1009c3804ca0ea1c888ca103b8f2120d404e3d9c260fd61c4e2e2f610f4"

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
