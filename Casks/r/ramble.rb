# frozen_string_literal: true

cask "ramble" do
  version "1.7.0"
  sha256 "b4d73fe64979937869b4c980c111a22e4516212735174eb4709f595c6fc8a76b"

  url "https://api.playsthetic.com/v1/ramble/download/#{version}/aarch64-apple-darwin"
  name "Ramble"
  desc "Cross-post with ease"
  homepage "https://playsthetic.com/ramble"

  livecheck do
    url "https://api.playsthetic.com/v1/ramble"
    strategy :json do |json|
      json["latest"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Ramble.app"

  zap trash: [
    "~/Library/Application Support/com.playsthetic.ramble",
    "~/Library/Caches/com.playsthetic.ramble",
    "~/Library/Preferences/com.playsthetic.ramble.plist",
  ]
end
