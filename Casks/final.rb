cask "final" do
  version "0.1.4"
  sha256 "fc2822d05e03f2c7873413e018226b8d16d1202bf92e8c1bef6609a48c57c950"

  url "https://dl.marrowkit.com/d/wannabespace/final/Final-#{version}-arm64.dmg"
  name "Final"
  desc "Chat client for command-line coding agents"
  homepage "https://final.marrowkit.com/"

  livecheck do
    url "https://dl.marrowkit.com/d/wannabespace/final/latest-mac-arm64.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Final.app"

  # ~/.final holds the person's chats: only --zap moves it to the Trash.
  zap trash: [
    "~/.final",
    "~/.local/bin/final",
    "~/Library/Application Support/com.wannabespace.final",
    "~/Library/Preferences/com.wannabespace.final.plist",
  ]
end
