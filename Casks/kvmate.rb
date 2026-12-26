cask "kvmate" do
  version "1.1.2"
  sha256 "f4bf71f1722ea6c7a6ac84b0d0e52272cc37356654017107becdb53a004ca965"

  url "https://releases.kvmate.s7i.dev/kvmate/stable/#{version}/KVMate-#{version}.dmg"
  name "KVMate"
  desc "Screen, keyboard and power of computers with Intel AMT"
  homepage "https://kvmate.s7i.dev/"

  livecheck do
    url "https://releases.kvmate.s7i.dev/kvmate/stable/update.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sequoia

  app "KVMate.app"

  zap trash: [
    "~/Library/Application Scripts/dev.s7i.kvmate",
    "~/Library/Containers/dev.s7i.kvmate",
  ]
end
