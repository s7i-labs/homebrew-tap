cask "kvmate" do
  version "1.1"
  sha256 "3226c2661e77e48713bb514cd948787dfa4c387fb8a20c48cbae238d7fb29db2"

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
