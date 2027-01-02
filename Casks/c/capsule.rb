# frozen_string_literal: true

cask "capsule" do
  version "0.12.0"
  sha256 "d5edd122e9c80fd2d6c01406735a6ba87c383d9bef5ecdd6635faff06d41a0b6"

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
