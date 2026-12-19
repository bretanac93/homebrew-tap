cask "yadbc" do
  version "1.1.0"
  sha256 "13e99d4da719f4c7597f203219f109464e38e9e9e7e2541c864c853e03f42abf"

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
