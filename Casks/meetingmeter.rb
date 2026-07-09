cask "meetingmeter" do
  version "1.0.0"
  sha256 "c3a37f157d5de3b6fbc3ad4db06799a5ff79ed5bbbd33fa33d508d72cffbee14"

  url "https://github.com/RaulFernandezNavarro/meetingmeter-app/releases/download/v#{version}/MeetingMeter-#{version}-universal.dmg"
  name "MeetingMeter"
  desc "Menu-bar counter that shows how expensive your meeting is getting, in real time"
  homepage "https://github.com/RaulFernandezNavarro/meetingmeter-app"

  app "MeetingMeter.app"

  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-dr", "com.apple.quarantine", "#{appdir}/MeetingMeter.app"],
                    sudo: false
  end

  zap trash: [
    "~/Library/Application Support/meetingmeter",
    "~/Library/Preferences/com.meetingmeter.app.plist",
    "~/Library/Saved Application State/com.meetingmeter.app.savedState",
  ]
end
