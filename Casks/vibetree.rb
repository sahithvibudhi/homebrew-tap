cask "vibetree" do
  version "0.4.0"

  on_arm do
    sha256 "92d472969939ed7e94ef173a3c0ced5b530bc57f9e0fc59c865df58bc205e544"
    url "https://github.com/sahithvibudhi/vibe-tree/releases/download/v#{version}/VibeTree-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "549c9cebd653296da3ea386d03e7266936689ffcecf9052b96557e6d090b6951"
    url "https://github.com/sahithvibudhi/vibe-tree/releases/download/v#{version}/VibeTree-#{version}-x64.dmg"
  end

  name "VibeTree"
  desc "Run AI coding agents in parallel git worktrees"
  homepage "https://github.com/sahithvibudhi/vibe-tree"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "VibeTree.app"

  zap trash: [
    "~/Library/Application Support/vibetree",
    "~/Library/Preferences/com.vibetree.app.plist",
    "~/Library/Saved Application State/com.vibetree.app.savedState",
  ]

  caveats <<~EOS
    VibeTree is not yet notarized by Apple, so macOS blocks the first launch.
    Open it once, then click Open Anyway under System Settings > Privacy & Security.
  EOS
end
