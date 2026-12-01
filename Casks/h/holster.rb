# frozen_string_literal: true

cask "holster" do
  version "0.7.0"
  sha256 "618381935153831fa47d3c949d28772264c2d8c73604aad98968dc188284e64b"

  url "https://api.playsthetic.com/v1/holster/download/#{version}/aarch64-apple-darwin"
  name "Holster"
  desc "Dock and app switcher in a ring under the pointer"
  homepage "https://playsthetic.com/holster"

  livecheck do
    url "https://api.playsthetic.com/v1/holster"
    strategy :json do |json|
      json["latest"]
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Holster.app"

  zap trash: [
    "~/Library/Caches/com.playsthetic.holster",
    "~/Library/HTTPStorages/com.playsthetic.holster",
    "~/Library/Preferences/com.playsthetic.holster.plist",
  ]
end
