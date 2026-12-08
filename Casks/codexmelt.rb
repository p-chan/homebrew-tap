cask "codexmelt" do
  version "0.1.1"
  sha256 "ecd9a9f43edda263e4e3a0cee9166ae3d34b2118c7569915b10712b01c572a66"

  url "https://github.com/p-chan/AgentMelts/releases/download/codexmelt-v#{version}/CodexMelt-#{version}.zip"
  name "CodexMelt"
  desc "Menu bar app showing Codex usage limits"
  homepage "https://github.com/p-chan/AgentMelts"

  livecheck do
    url :url
    regex(/^codexmelt-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "CodexMelt.app"

  uninstall quit: "im.p-chan.CodexMelt"
end
