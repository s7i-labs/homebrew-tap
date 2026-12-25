cask "kvmate" do
  version "1.1.1"
  sha256 "ae40de75b49d595428a2cf3d984b9b3eb4615e46bcba3cf921f2fa8d3bd4e616"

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
