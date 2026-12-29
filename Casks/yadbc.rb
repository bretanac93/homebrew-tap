cask "yadbc" do
  version "1.7.0"
  sha256 "9aa04e3e46bf269e6a353d6fdc190769b6ae82bd45c076f39282dc5fb57f3c9b"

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
