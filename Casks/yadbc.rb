cask "yadbc" do
  version "1.5.1"
  sha256 "807e5ddc9aa6ee0121eaa7a9bd086769b3e3698292be830ab73ccfee5b5663ed"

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
