# frozen_string_literal: true

cask "rigorous" do
  version "0.14.0"
  sha256 "edb506d515d0e95835f2af9e58ddd687b1021269b6f07373a2be2566c9bef88d"

  url "https://api.playsthetic.com/v1/rigorous/download/#{version}/aarch64-apple-darwin"
  name "Rigorous"
  desc "Rigs and animates GLB characters"
  homepage "https://playsthetic.com/rigorous"

  livecheck do
    url "https://api.playsthetic.com/v1/rigorous"
    strategy :json do |json|
      json["latest"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Rigorous.app"
  binary "#{appdir}/Rigorous.app/Contents/MacOS/rigorous"

  zap trash: [
    "~/Library/Application Support/rigorous",
    "~/Library/Caches/rigorous",
  ]
end
