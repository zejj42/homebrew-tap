cask "zejj42-tts" do
  version "1.1.2"
  sha256 "02f531fe90db3336b56cb1f0abd2c39a85a216306fbd71ec05e1a66dec4f3026"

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
