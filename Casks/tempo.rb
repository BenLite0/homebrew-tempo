cask "tempo" do
  version "0.1.11"
  sha256 "30a8bd3bb5433170a7d002fd1a78baffa71a008862ffeddadd19c8a9410d2697"

  url "https://github.com/BenLite0/tempo-player/releases/download/v#{version}/Tempo_#{version}_universal.dmg"
  name "Tempo"
  desc "Music player for Spotify, SoundCloud and local files, with group listening"
  homepage "https://github.com/BenLite0/tempo-player"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "Tempo.app"

  zap trash: [
    "~/Library/Application Support/app.tempo.player",
    "~/Library/Caches/app.tempo.player",
    "~/Library/HTTPStorages/app.tempo.player",
    "~/Library/Preferences/app.tempo.player.plist",
    "~/Library/Saved Application State/app.tempo.player.savedState",
    "~/Library/WebKit/app.tempo.player",
  ]

  caveats <<~EOS
    Tempo isn't notarized by Apple yet, so the first time you open it macOS says
    it can't verify the app. Click Done, then open System Settings → Privacy &
    Security and click "Open Anyway" next to Tempo. You only need to do this once
    per version.
  EOS
end
