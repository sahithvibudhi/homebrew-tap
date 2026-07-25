cask "vibetree" do
  version "0.2.0"

  on_arm do
    sha256 "cb8a9df6f7d18a65bad24e288b15299ca2f8ee63d6c40a2ff2d81c169c9796a7"
    url "https://github.com/sahithvibudhi/vibe-tree/releases/download/v#{version}/VibeTree-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "fdb0784ee9e9e0e3e9be7e72ee6214f25ad5db306dd81569671dd8b213b55341"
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
    VibeTree is not yet notarized by Apple. Install without the quarantine flag:
      brew install --cask --no-quarantine sahithvibudhi/tap/vibetree
    Or launch once and approve it under System Settings > Privacy & Security.
  EOS
end
