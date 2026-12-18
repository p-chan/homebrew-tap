cask "mxm" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.5"
  sha256 arm:   "760ddffd3cad881a2c90d0930fd17dbf9a485c350965c8f9d8ebc5bd87f9dbc7",
         intel: "609e12b91b6e0dc778fba8a6e3f12a549a4ea443a4c4d986e8e1ea193da36ce5"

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
