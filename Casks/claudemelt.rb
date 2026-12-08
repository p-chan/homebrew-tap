cask "claudemelt" do
  version "0.1.1"
  sha256 "d27b2c65a604b257988d3c425b03932f9b355f4f677afc1dfd3bc8bf118f9b22"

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
  depends_on macos: :tahoe

  app "ClaudeMelt.app"

  uninstall quit: "im.p-chan.ClaudeMelt"
end
