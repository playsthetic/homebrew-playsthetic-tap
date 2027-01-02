# frozen_string_literal: true

cask "dawg" do
  version "0.1.0"
  sha256 "a2a2ccc9a80f748a532cfdfc43d2de90535b2257dc0d05c51daf3ff448dfce2c"

  url "https://api.playsthetic.com/v1/dawg/download/#{version}/aarch64-apple-darwin"
  name "Dawg"
  desc "Makes music as a graph"
  homepage "https://playsthetic.com/dawg"

  livecheck do
    url "https://api.playsthetic.com/v1/dawg"
    strategy :json do |json|
      json["latest"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Dawg.app"

  zap trash: [
    "~/Library/Application Support/com.playsthetic.dawg",
    "~/Library/Caches/com.playsthetic.dawg",
    "~/Library/Preferences/com.playsthetic.dawg.plist",
  ]
end
