cask "imagine-record" do
  arch arm: "arm64"

  version "1.0.0"
  sha256 "be61842e6718dadfa42bbefeae8609e36bfdf2eb5ba688b548547cb335a6ae2a"

  url "https://github.com/anusheel/record/releases/download/v#{version}/Imagine-Record-macOS.dmg"
  name "Imagine Record"
  desc "100% on-device voice and screen recorder with live transcription and local AI"
  homepage "https://github.com/anusheel/record"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Imagine Record.app"

  zap trash: [
    "~/Library/Application Support/Imagine Record",
    "~/Library/Caches/ai.imagine.record",
    "~/Library/Preferences/ai.imagine.record.plist",
  ]
end
