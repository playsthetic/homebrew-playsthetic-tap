# frozen_string_literal: true

cask "rigorous" do
  version "0.13.0"
  sha256 "9f23e336d482adb4f4e90dcf6c6c325927a39a0ff0374e5f0cb7cc8730d90c90"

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
