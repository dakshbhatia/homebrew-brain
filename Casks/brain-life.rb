cask "brain-life" do
  version "0.1.12"
  sha256 "02f1e2c1ee3e41923ec25d2faf3e8b54ac4b685d1685264147ee267c446498c5"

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
