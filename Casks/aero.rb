cask "aero" do
  version "0.2.0"
  sha256 "92badecfc54e2d1fb673de8d82bba50a70cd46e80fa09ef7f22568b6c0837301"

  url "https://releases.aero.s7i.dev/aero/stable/#{version}/Aero-macos-arm64-#{version}.dmg"
  name "Aero"
  desc "Go editor"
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

  # The DMG's Aero.app is a self-extracting wrapper; unpack the signed app it carries,
  # as its first launch would, so the binary above exists.
  preflight_steps do
    move "Aero.app/Contents/Resources/*.tar.zst", "Aero.app.tar.zst", source_glob: true
    remove "Aero.app", recursive: true
    run "/usr/bin/tar", args: ["-xf", "{{staged_path}}/Aero.app.tar.zst", "-C", "{{staged_path}}"]
    remove "Aero.app.tar.zst"
  end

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
