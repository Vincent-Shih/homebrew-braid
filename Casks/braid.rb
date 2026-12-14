# Homebrew cask for Braid: https://github.com/Vincent-Shih/braid
# Template: scripts/update-tap.sh fills in the version and checksum and pushes it to the tap.
cask "braid" do
  version "0.3.0"
  sha256 "66dabbb9538b7d49cc4cf43181254b2e31c6b11b76f177b6dc735dba29e72528"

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
