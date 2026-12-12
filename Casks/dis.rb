cask "dis" do
  version "0.15.2"
  sha256 "1824c23072f666bda4bce26deef8a8781884c62b4115c06c504fa0785ca60ef5"

  url "https://api.disein.app/releases/v#{version}/Dis-#{version}-universal.dmg",
      verified: "api.disein.app/releases/"
  name "Dis"
  desc "Design tool for you and your coding agents"
  homepage "https://disein.app/"

  livecheck do
    url "https://api.disein.app/releases/latest"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Dis.app"

  zap trash: [
    "~/.dis",
    "~/Library/Application Support/dev.dis.editor",
    "~/Library/Caches/dev.dis.editor",
    "~/Library/HTTPStorages/dev.dis.editor",
    "~/Library/Preferences/dev.dis.editor.plist",
    "~/Library/Saved Application State/dev.dis.editor.savedState",
    "~/Library/WebKit/dev.dis.editor",
  ]
end
