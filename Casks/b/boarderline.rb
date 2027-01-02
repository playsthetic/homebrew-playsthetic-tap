# frozen_string_literal: true

cask "boarderline" do
  version "0.1.0"
  sha256 "4782b766b512857d22305c56480c91bc0c50a88b1fbf47ecc62810f099e0fc66"

  url "https://api.playsthetic.com/v1/boarderline/download/#{version}/aarch64-apple-darwin"
  name "Boarderline"
  desc "Storyboards drawn shot by shot"
  homepage "https://playsthetic.com/boarderline"

  livecheck do
    url "https://api.playsthetic.com/v1/boarderline"
    strategy :json do |json|
      json["latest"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Boarderline.app"

  zap trash: [
    "~/Library/Application Support/com.playsthetic.boarderline",
    "~/Library/Caches/com.playsthetic.boarderline",
    "~/Library/Preferences/com.playsthetic.boarderline.plist",
  ]
end
