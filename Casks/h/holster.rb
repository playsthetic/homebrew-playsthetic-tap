# frozen_string_literal: true

cask "holster" do
  version "0.13.0"
  sha256 "f595a80a4bcf6f8db45d59b14cc3753c4b1df80b2261691f07a13efc6e53e673"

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
