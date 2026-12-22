cask "turbo-reader" do
  arch arm: "aarch64", intel: "x64"

  version "0.40.0"
  sha256 arm:   "628671fb132eb409248a05b0c6147ac495874bfcb5e2fcdcecf8c6d9d8641109",
         intel: "cc19c174d7f84579a59406fb1d4e43b0d238e00b2c3d32818591f8dc64bcc785"

  url "https://github.com/t21dev/turbo-reader/releases/download/v#{version}/Turbo.Reader_#{version}_#{arch}.dmg"
  name "Turbo Reader"
  desc "Fast, small RSS reader with a local agent server"
  homepage "https://turbo-reader.t21.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on :macos

  app "Turbo Reader.app"
  # `turbo-reader --mcp` for Claude Code, Codex and other MCP clients.
  binary "#{appdir}/Turbo Reader.app/Contents/MacOS/turbo-reader"

  # The app is not notarised yet. Without this, macOS reports it as damaged.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Turbo Reader.app"]
  end

  zap trash: [
    "~/Library/Application Support/dev.t21.turbo-reader",
    "~/Library/Caches/dev.t21.turbo-reader",
    "~/Library/Preferences/dev.t21.turbo-reader.plist",
    "~/Library/Saved Application State/dev.t21.turbo-reader.savedState",
    "~/Library/WebKit/dev.t21.turbo-reader",
  ]

  caveats <<~EOS
    Turbo Reader is not notarised by Apple yet. This cask clears the
    quarantine flag after install so the app opens normally.
  EOS
end
