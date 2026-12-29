cask "aero" do
  version "0.3.0"
  sha256 "00884f5967a972c4023c5a76d89c027a988197fcf2833aa0c00fdcce9fab477f"

  url "https://releases.aero.s7i.dev/aero/stable/#{version}/Aero-macos-arm64-#{version}.dmg"
  name "Aero"
  desc "Code editor"
  homepage "https://s7i.dev/"

  livecheck do
    url "https://releases.aero.s7i.dev/aero/stable/update.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Aero.app"
  binary "#{appdir}/Aero.app/Contents/Resources/app/bin/aero"

  zap trash: [
    "~/Library/Application Support/Aero",
    "~/Library/Application Support/dev.s7i.aero",
    "~/Library/Caches/Aero",
    "~/Library/Caches/dev.s7i.aero",
    "~/Library/HTTPStorages/dev.s7i.aero",
    "~/Library/Preferences/dev.s7i.aero.plist",
    "~/Library/Saved Application State/dev.s7i.aero.savedState",
    "~/Library/WebKit/dev.s7i.aero",
  ]
end
