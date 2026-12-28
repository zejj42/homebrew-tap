cask "zejj42-tts" do
  version "1.1.1"
  sha256 "de28ba4b2758c5df4db002561efa697a5d2f9c388525e1c4bf83320afe1127c5"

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
