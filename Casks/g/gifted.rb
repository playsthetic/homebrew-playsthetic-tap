# frozen_string_literal: true

cask "gifted" do
  version "0.10.0"
  sha256 "c3e52a5c6de4457b982930fd7dc472240160e972a3667763746e41616fb54bd3"

  url "https://api.playsthetic.com/v1/gifted/download/#{version}/aarch64-apple-darwin"
  name "Gifted"
  desc "GIF-based infinite music videos reacting to live audio"
  homepage "https://playsthetic.com/gifted"

  livecheck do
    url "https://api.playsthetic.com/v1/gifted"
    strategy :json do |json|
      json["latest"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Gifted.app"

  zap trash: [
    "~/Library/Application Support/com.playsthetic.gifted",
    "~/Library/Caches/com.playsthetic.gifted",
    "~/Library/Preferences/com.playsthetic.gifted.plist",
  ]
end
