# frozen_string_literal: true

cask "boardom" do
  version "0.1.0"
  sha256 "198688e9e0b53f05542f6c817d835740f05e7d44b313492bf8f70ab09aa2b1b0"

  url "https://api.playsthetic.com/v1/boardom/download/#{version}/aarch64-apple-darwin"
  name "Boardom"
  desc "Storyboards drawn shot by shot"
  homepage "https://playsthetic.com/boardom"

  livecheck do
    url "https://api.playsthetic.com/v1/boardom"
    strategy :json do |json|
      json["latest"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Boardom.app"

  zap trash: [
    "~/Library/Application Support/com.playsthetic.boardom",
    "~/Library/Caches/com.playsthetic.boardom",
    "~/Library/Preferences/com.playsthetic.boardom.plist",
  ]
end
