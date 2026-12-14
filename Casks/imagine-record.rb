cask "imagine-record" do
  version "1.0.0"
  sha256 "42c568d6cfe89e65983e7abb483788356cfc194fe504f0bf2ad5b4e419c64507"

  url "https://github.com/anusheel/record/releases/download/v#{version}/Imagine-Record-macOS.dmg"
  name "Imagine Record"
  desc "100% on-device voice and screen recorder with live transcription and local AI"
  homepage "https://github.com/anusheel/record"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Imagine Record.app"

  zap trash: [
    "~/Library/Application Support/Imagine Record",
    "~/Library/Caches/ai.imagine.record",
    "~/Library/Preferences/ai.imagine.record.plist",
  ]
end
