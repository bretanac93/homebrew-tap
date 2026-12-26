cask "yadbc" do
  version "1.5.2"
  sha256 "299835f4cbe7e1b21c1b2a53195ac7e8ca54b44cc74905c1466c4a6c729ec135"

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
