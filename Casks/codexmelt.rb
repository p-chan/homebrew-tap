cask "codexmelt" do
  version "0.1.0"
  sha256 "111c57580f3cadf48346805aef628f9e28bf76151bbd826997999b9fcf299a76"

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
  depends_on macos: ">= :tahoe"

  app "CodexMelt.app"

  uninstall quit: "im.p-chan.CodexMelt"
end
