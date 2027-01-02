# frozen_string_literal: true

cask "boarderline" do
  version "0.2.0"
  sha256 "c70fc13d947c2242f2fe4a61afa52b085f59197c63c17cb8b7e069ad2cf20985"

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
