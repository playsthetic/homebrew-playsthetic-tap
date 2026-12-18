# frozen_string_literal: true

cask "reporama" do
  version "0.14.0"
  sha256 "2c23335df18a2da5971dbdca7520c287990e43c35a6d1835fdb3323553ffb101"

  url "https://api.playsthetic.com/v1/reporama/download/#{version}/aarch64-apple-darwin"
  name "Reporama"
  desc "Visual diffs for binary files in Git"
  homepage "https://playsthetic.com/reporama"

  livecheck do
    url "https://api.playsthetic.com/v1/reporama"
    strategy :json do |json|
      json["latest"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Reporama.app"

  zap trash: [
    "~/Library/Application Support/com.playsthetic.reporama",
    "~/Library/Caches/com.playsthetic.reporama",
    "~/Library/Preferences/com.playsthetic.reporama.plist",
  ]
end
