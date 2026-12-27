cask "zejj42-tts" do
  version "1.1.0"
  sha256 "8dab1a69d09b35292f9a298cef1b9ef79a3e6e179bdba9c3e8439855f609450a"

  url "https://github.com/zejj42/zejj42-tts-releases/releases/download/v#{version}/zejj42-TTS-#{version}.dmg"
  name "zejj42 TTS"
  desc "Reads selected text aloud with voices that run offline"
  homepage "https://github.com/zejj42/zejj42-tts-releases"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "zejj42 TTS.app"

  uninstall quit: "com.zejj42.TTS"

  zap trash: [
    "~/Library/Application Support/zejj42-tts",
    "~/Library/Preferences/com.zejj42.TTS.plist",
  ]
end
