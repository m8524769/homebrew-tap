# typed: strict
# frozen_string_literal: true

cask "mermaid-code" do
  arch arm: "aarch64", intel: "x64"

  version "0.11.0"
  sha256 arm:   "456d8cd812d14d2b379fa19119a6f9c9c1100ccec90920a742c348a6e605d51c",
         intel: "54b41580e1a3ad14a68dc78f3ae7457443a87f16a277d75312439617a934772a"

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
