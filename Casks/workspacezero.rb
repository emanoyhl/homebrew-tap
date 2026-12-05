cask "workspacezero" do
  version "1.0.0"
  sha256 "7a74cb886ece7c74364705ba4d471e2e7de2de326fa59578ff3c6f083bf178ce"

  url "https://github.com/emanoyhl/workspacezero/releases/download/v#{version}/WorkspaceZero_v#{version}.dmg",
      verified: "github.com/emanoyhl/workspacezero/"
  name "WorkspaceZero"
  desc "Native macOS spatial terminal aggregator with isolated histories and auto-tiling"
  homepage "https://workspacezero.app/"

  depends_on macos: :sonoma

  app "WorkspaceZero.app"

  zap trash: [
    "~/Library/Application Support/WorkspaceZero",
    "~/Library/Preferences/net.emanoyhl.WorkspaceZero.plist",
    "~/.workspacezero",
  ]
end
