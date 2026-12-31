cask "meterluma" do
  version "0.1.8"
  sha256 "c34dad3a581fdba6f6f9a74543f4c39be82ab775ae71564ecdf9a25742038313"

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
