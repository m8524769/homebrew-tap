# typed: strict
# frozen_string_literal: true

cask "mermaid-code" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.8"
  sha256 arm:   "4a967ac1bdf5f7d040cbebccba70a58bb5308d3597c753c796f39f506c2f3934",
         intel: "b72330fc7ed899469a8e0148224c395283df1effefdd437bea53f0c3c10635b0"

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
