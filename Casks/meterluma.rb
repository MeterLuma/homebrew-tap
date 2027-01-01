cask "meterluma" do
  version "0.2.0"
  sha256 "d19c4f7fc767f87a8ecab3e2fc018dc86a360d5b9e8b4b647c92ef92cf087a30"

  url "https://downloads.meterluma.com/#{version}/MeterLuma_#{version}_universal.dmg"
  name "MeterLuma"
  desc "Menu bar meter for AI coding tool allowances and reset times"
  homepage "https://meterluma.com/"

  livecheck do
    url "https://downloads.meterluma.com/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "MeterLuma.app"

  uninstall launchctl: "MeterLuma",
            quit:      "app.meterluma.desktop"

  zap trash: [
    "~/Library/Application Support/app.meterluma.desktop",
    "~/Library/Caches/app.meterluma.desktop",
    "~/Library/LaunchAgents/MeterLuma.plist",
    "~/Library/Preferences/app.meterluma.desktop.plist",
    "~/Library/WebKit/app.meterluma.desktop",
  ]

  caveats <<~EOS
    MeterLuma is not signed by Apple. The first time you open it, macOS says it
    cannot verify the developer. Open System Settings → Privacy & Security and
    choose Open Anyway next to the MeterLuma message.

    MeterLuma updates itself and asks before installing an update.
  EOS
end
