# frozen_string_literal: true

cask "capsule" do
  version "0.11.0"
  sha256 "81e09904ac91c49c788a1dd2a4ea250adbdae9e504e24795c7ef2b659034265a"

  url "https://api.playsthetic.com/v1/capsule/download/#{version}/aarch64-apple-darwin"
  name "Capsule"
  desc "Makes images and 3D models from text"
  homepage "https://playsthetic.com/capsule"

  livecheck do
    url "https://api.playsthetic.com/v1/capsule"
    strategy :json do |json|
      json["latest"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Capsule.app"

  zap trash: [
    "~/Library/Application Support/com.playsthetic.dawg",
    "~/Library/Caches/com.playsthetic.dawg",
    "~/Library/Preferences/com.playsthetic.dawg.plist",
  ]
end
