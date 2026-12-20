# frozen_string_literal: true

cask "bordo" do
  version "0.1.0"
  sha256 "9bcc716001ef38e0e6df13a911aacea44cae38e79fac1c595137e8447a5dc011"

  url "https://api.playsthetic.com/v1/bordo/download/#{version}/aarch64-apple-darwin"
  name "Boardom"
  desc "Storyboards drawn shot by shot"
  homepage "https://playsthetic.com/bordo"

  livecheck do
    url "https://api.playsthetic.com/v1/bordo"
    strategy :json do |json|
      json["latest"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Boardom.app"

  zap trash: [
    "~/Library/Application Support/com.playsthetic.bordo",
    "~/Library/Caches/com.playsthetic.bordo",
    "~/Library/Preferences/com.playsthetic.bordo.plist",
  ]
end
