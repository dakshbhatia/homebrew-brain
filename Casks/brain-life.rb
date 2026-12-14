cask "brain-life" do
  version "0.1.7"
  sha256 "00b8035c6484b7445ff3de63a830697f39b1ed63bf5eea64d8f8ce3f5bf1fcc9"

  url "https://github.com/dakshbhatia/brain-life/releases/download/v#{version}/BrainLife-#{version}.dmg"
  name "Brain Life"
  desc "Local search and activity graph for messages, events and places"
  homepage "https://github.com/dakshbhatia/brain-life"

  livecheck do
    url "https://github.com/dakshbhatia/brain-life/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  # The app updates itself with Sparkle (Settings > Check for Updates…), so `brew upgrade` leaves it alone.
  auto_updates true
  depends_on macos: :sonoma

  app "BrainLife.app"
  binary "#{appdir}/BrainLife.app/Contents/MacOS/BrainLife", target: "brain-life"
  binary "#{appdir}/BrainLife.app/Contents/MacOS/brain-life-mcp"

  uninstall quit: "com.braincomputer.BrainLife"

  zap trash: [
    "~/Library/Application Support/Brain/Life",
    "~/Library/Caches/com.braincomputer.BrainLife",
    "~/Library/HTTPStorages/com.braincomputer.BrainLife",
    "~/Library/Preferences/com.braincomputer.BrainLife.plist",
  ]
end
