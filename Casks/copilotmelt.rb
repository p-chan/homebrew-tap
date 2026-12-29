cask "copilotmelt" do
  version "0.1.0"
  sha256 "26e16279f6c50c9740f915c7b01dc792c2a9f0a3e9b23a2e6ef33eb4990cc871"

  url "https://github.com/p-chan/AgentMelts/releases/download/copilotmelt-v#{version}/CopilotMelt-#{version}.zip"
  name "CopilotMelt"
  desc "Menu bar app showing GitHub Copilot usage limits"
  homepage "https://github.com/p-chan/AgentMelts"

  livecheck do
    url :url
    regex(/^copilotmelt-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "CopilotMelt.app"

  uninstall quit: "im.p-chan.CopilotMelt"
end
