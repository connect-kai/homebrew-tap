cask "tunnelhand" do
  version "1.0.2"
  sha256 "df8d2fede42462bcc19798c783ffa26e3c69a1cb84d079ee4da6eeb238842cc9"

  url "https://github.com/connect-kai/tunnelhand/releases/download/v#{version}/Tunnelhand-#{version}.zip"
  name "Tunnelhand"
  desc "Keeps local MCP servers connected to ChatGPT from the menu bar"
  homepage "https://github.com/connect-kai/tunnelhand"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Tunnelhand.app"

  uninstall quit: "io.github.connect-kai.tunnelhand"

  zap trash: [
    "~/Library/Application Support/io.github.connect-kai.tunnelhand",
    "~/Library/Caches/io.github.connect-kai.tunnelhand",
    "~/Library/Preferences/io.github.connect-kai.tunnelhand.plist",
    "~/Library/Saved Application State/io.github.connect-kai.tunnelhand.savedState",
  ]

  caveats <<~EOS
    Tunnelhand isn't notarized by Apple yet, so macOS stops it the first time.
    Open it once, then choose Open Anyway in
    System Settings > Privacy & Security.
  EOS
end
