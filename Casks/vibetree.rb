cask "vibetree" do
  version "0.3.0"

  on_arm do
    sha256 "63b321b6ad3a7cbeaf127c32ef21da89fa7279192aa624692ab0068c63883a6a"
    url "https://github.com/sahithvibudhi/vibe-tree/releases/download/v#{version}/VibeTree-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "b5f21b2f2a1995354d42daa6605f7993315bf68c1e4d5508e9dc9094c69f0614"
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
