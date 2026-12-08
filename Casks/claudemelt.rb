cask "claudemelt" do
  version "0.1.0"
  sha256 "b43ae6982fde1719585b7dea27915babb2f302e60964c07b508a2a5d0a049fe3"

  url "https://github.com/p-chan/AgentMelts/releases/download/claudemelt-v#{version}/ClaudeMelt-#{version}.zip"
  name "ClaudeMelt"
  desc "Menu bar app showing Claude Code usage limits"
  homepage "https://github.com/p-chan/AgentMelts"

  livecheck do
    url :url
    regex(/^claudemelt-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "ClaudeMelt.app"

  uninstall quit: "im.p-chan.ClaudeMelt"
end
