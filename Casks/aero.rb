cask "aero" do
  version "0.3.3"
  sha256 "e48abe9c4986c621285df77d484a5d766326bf226e109471dee26ee2493a3c19"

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
