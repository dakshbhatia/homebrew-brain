cask "brain-life" do
  version "0.1.3"
  sha256 "99ca5f63fb85c2d4ecd92963b675136785efcd6edee72405a3d499f3e4f523bf"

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
