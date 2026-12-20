# typed: strict
# frozen_string_literal: true

cask "mermaid-code" do
  arch arm: "aarch64", intel: "x64"

  version "0.11.1"
  sha256 arm:   "99065007148f521ed256b64b6dd2b3cf3218b0d78ac6f58c9fafa46b8b5bc400",
         intel: "d91c960dc279c082b08821a6a370a3ad703518655087ba169b023d140ab5699f"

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
