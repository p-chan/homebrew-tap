cask "mxm" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.4"
  sha256 arm:   "1132454222631d17929a301c4fa7c3403e90b81c15bb3916ade0f4e15386175b",
         intel: "02620b3a3a814e47550b6fe4688d518bc93159ca37c41ae2a3dce1980de564e6"

  url "https://github.com/p-chan/mxm/releases/download/v#{version}/mxm-#{arch}-apple-darwin.tar.xz"
  name "mxm"
  desc "CLI and daemon for configuring Logitech MX Master mice"
  homepage "https://github.com/p-chan/mxm"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  binary "mxm-#{arch}-apple-darwin/mxm"

  # Replace the daemon copy only for people who ran `mxm service install`.
  # `uninstall launchctl:` is left out on purpose: it also runs on upgrade,
  # and would remove the service that this update keeps.
  postflight_steps do
    run "mxm-{{arch}}-apple-darwin/mxm",
        base:           :staged_path,
        args:           ["service", "update"],
        print_stdout:   true,
        writable_paths: ["Library/Application Support/mxm"],
        writable_base:  :home
  end

  zap launchctl: "io.github.p-chan.mxm",
      trash:     [
        "~/Library/Application Support/mxm",
        "~/Library/LaunchAgents/io.github.p-chan.mxm.plist",
        "~/Library/Logs/mxm.log",
      ]
end
