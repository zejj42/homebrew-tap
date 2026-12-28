cask "zejj42-tts" do
  version "1.1.3"
  sha256 "7e538f6fc05a9f881643cde99f79943935dc9f9c61cf33e1d91366802adffcd6"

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
