cask "beacon" do
  version "1.4.0"
  sha256 "27b074fba38beca4652b86ac9e9d333e2409aa6cb7957fa87cfc29a08ea8b602"

  url "https://github.com/Avivhdr/beacon/releases/download/v#{version}/Beacon-#{version}.dmg"
  name "Beacon"
  desc "Menu bar app for GitHub notifications, reviews and your PRs"
  homepage "https://beacon-for-github.vercel.app"

  depends_on macos: :sonoma

  auto_updates true

  app "Beacon.app"

  zap trash: [
    "~/.config/beacon",
    "~/Library/Application Support/Beacon",
    "~/Library/Preferences/com.avivhadar.Beacon.plist",
  ]
end
