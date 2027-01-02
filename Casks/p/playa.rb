# frozen_string_literal: true

cask "playa" do
  version "1.11.0"
  sha256 "544164abf632232af2cf91b42dae3a66e8086149010918e9da77e52fc137a047"

  url "https://api.playsthetic.com/v1/playa/download/#{version}/aarch64-apple-darwin"
  name "Playa"
  desc "Play your own music"
  homepage "https://playsthetic.com/playa"

  livecheck do
    url "https://api.playsthetic.com/v1/playa"
    strategy :json do |json|
      json["latest"]
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Playa.app"

  zap trash: [
    "~/Library/Application Scripts/com.playsthetic.playa",
    "~/Library/Containers/com.playsthetic.playa",
  ]
end
