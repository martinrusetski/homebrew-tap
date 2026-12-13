cask "true-tone-manager" do
  version "0.5.3"
  sha256 "43250329a588733d2594ad228d54ad85806689e7555bba042ae76faf15e4ce25"

  url "https://github.com/martinrusetski/true-tone-manager/releases/download/v#{version}/TrueToneManager-v#{version}.dmg"
  name "TrueTone Manager"
  desc "Automatically toggle True Tone per application"
  homepage "https://github.com/martinrusetski/true-tone-manager"

  auto_updates true
  depends_on macos: :ventura

  app "TrueTone Manager.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/TrueTone Manager.app"]
  end

  zap trash: [
    "~/Library/Application Support/TrueToneManager",
    "~/Library/Caches/com.truetonemanager.app",
    "~/Library/HTTPStorages/com.truetonemanager.app",
    "~/Library/Preferences/com.truetonemanager.app.plist",
  ]
end
