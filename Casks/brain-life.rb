cask "brain-life" do
  version "0.1.2"
  sha256 "3888cda2ea3865cbed6b831417b4e24577026751d925824a504a9b4d8c28aba9"

  # script/release.sh fills version and sha256 from the built DMG; the URL is live once the DMG is
  # attached to the GitHub release of dakshbhatia/brain-life (dist/INTEGRATION.md, "Publishing").
  url "https://github.com/dakshbhatia/brain-life/releases/download/v#{version}/BrainLife-#{version}.dmg"
  name "Brain Life"
  desc "Local MCP server that gives your agents your personal data"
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
