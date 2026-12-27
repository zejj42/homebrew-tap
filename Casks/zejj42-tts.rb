cask "zejj42-tts" do
  version "1.0.2"
  sha256 "8aa3a49db899a55e3f57dcc17838d601719c943e6f7953ded5c61c1fc32ced5b"

  url "https://github.com/zejj42/zejj42-tts-releases/releases/download/v#{version}/zejj42-TTS-#{version}.dmg"
  name "zejj42 TTS"
  desc "Reads selected text aloud with voices that run offline"
  homepage "https://github.com/zejj42/zejj42-tts-releases"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "zejj42 TTS.app"

  uninstall quit: "com.zejj42.TTS"

  zap trash: [
    "~/Library/Application Support/zejj42-tts",
    "~/Library/Preferences/com.zejj42.TTS.plist",
  ]
end
