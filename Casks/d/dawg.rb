# frozen_string_literal: true

cask "dawg" do
  version "0.2.0"
  sha256 "a4236822d5643972e1bde5dd89261a5835e59b44f97d8c347268cd68bf3cf31e"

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
