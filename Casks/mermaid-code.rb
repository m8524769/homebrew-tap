# typed: strict
# frozen_string_literal: true

cask "mermaid-code" do
  arch arm: "aarch64", intel: "x64"

  version "0.10.0"
  sha256 arm:   "ae1887318051c1bf1ef05b68e2635bbac4d442a563cee88bd7db16d2d3a473b1",
         intel: "9a7ba75829662f94e02bf6ecc4054f6689cd8746039dc0c3e79aaf6a203837c0"

  url "https://github.com/m8524769/mermaid-code/releases/download/v#{version}/Mermaid.Code_#{version}_#{arch}.dmg"
  name "Mermaid Code"
  desc "Desktop Mermaid diagram editor built for AI-first workflows"
  homepage "https://mermaid-code.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Mermaid Code.app"

  zap trash: [
    "~/Library/Application Support/com.m8524769.mermaid-code",
    "~/Library/Caches/com.m8524769.mermaid-code",
    "~/Library/Preferences/com.m8524769.mermaid-code.plist",
    "~/Library/WebKit/com.m8524769.mermaid-code",
  ]

  caveats <<~EOS
    Mermaid Code is not signed with an Apple Developer certificate.
    If macOS blocks the app on first launch, run:
      xattr -dr com.apple.quarantine "/Applications/Mermaid Code.app"
  EOS
end
