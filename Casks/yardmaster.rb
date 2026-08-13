cask "yardmaster" do
  version "0.2.4"
  sha256 "e7f254aee54c2b1693b8c50887fdde9722e561d77866b522d0191c5564434a65"

  url "https://github.com/blothecap/yardmaster/releases/download/v#{version}/Yardmaster-#{version}-arm64.dmg"
  name "Yardmaster"
  desc "Claude-native terminal for managing multiple Claude Code sessions"
  homepage "https://yardmaster.me/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Yardmaster.app"

  zap trash: [
    "~/Library/Application Support/yardmaster",
    "~/Library/Logs/yardmaster-update.log",
  ]

  caveats <<~EOS
    Yardmaster is not notarized yet — install with --no-quarantine to skip
    Gatekeeper's warning entirely:
      brew install --cask --no-quarantine blothecap/tap/yardmaster
    If macOS already reports the app as damaged, run:
      xattr -cr /Applications/Yardmaster.app

    Yardmaster needs Claude Code at runtime (it can also install it for you on
    first launch via the in-app flow, or: npm install -g @anthropic-ai/claude-code).

    The app updates itself in-app; `brew upgrade` is optional.
  EOS
end
