cask "kvmate" do
  version "1.2"
  sha256 "cd49713643637f1a728d488828198a8390f2c68654186df710411a26d28086f7"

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
