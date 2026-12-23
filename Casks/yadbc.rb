cask "yadbc" do
  version "1.4.0"
  sha256 "f6d9a546f82839c46715bc86829a3f81d34477461a548e34418401ce0a0f18d3"

  url "https://github.com/bretanac93/yadbc/releases/download/v#{version}/yadbc-macos-universal.zip"
  name "yadbc"
  desc "Native SQL client for PostgreSQL, MySQL and SQLite"
  homepage "https://cesarbretana.com/yadbc/"

  depends_on macos: ">= :big_sur"

  app "yadbc.app"
  binary "#{appdir}/yadbc.app/Contents/MacOS/yadbc-mcp"

  # The app isn't notarized (no Apple Developer ID yet), so Gatekeeper would
  # refuse to open it.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/yadbc.app"]
  end

  zap trash: "~/Library/Application Support/yadbc"
end
