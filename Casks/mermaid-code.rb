# typed: strict
# frozen_string_literal: true

cask "mermaid-code" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.7"
  sha256 arm:   "ac2009ea05c73fdf31f7a9aab175faff7bf88b082775d0106c358b563668e869",
         intel: "790ad15669edc6c0714c0fbcc737e157536d92020aa84b784505a461b6537a5e"

  url "https://github.com/m8524769/mermaid-code/releases/download/v#{version}/Mermaid.Code_#{version}_#{arch}.dmg",
      verified: "github.com/m8524769/mermaid-code/"
  name "Mermaid Code"
  desc "Desktop Mermaid diagram editor built for AI-first workflows"
  homepage "https://mermaid-code.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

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
