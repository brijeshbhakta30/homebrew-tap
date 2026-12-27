cask "couchlight" do
  version "0.1.0"
  sha256 "9804c237e51d44bfdbb6c0d16a0ada5bdcb5e85de1f2a175ce5f81b8220231c8"

  url "https://github.com/brijeshbhakta30/couchlight/releases/download/v#{version}/Couchlight-#{version}.dmg"
  name "Couchlight"
  desc "Library and player for local shows and movies"
  homepage "https://brijeshbhakta.com/couchlight/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Couchlight.app"

  zap trash: [
    "~/Library/Application Support/io.github.brijeshbhakta30.couchlight",
    "~/Library/Caches/io.github.brijeshbhakta30.couchlight",
    "~/Library/HTTPStorages/io.github.brijeshbhakta30.couchlight",
    "~/Library/Preferences/io.github.brijeshbhakta30.couchlight.plist",
  ]

  caveats <<~EOS
    Couchlight needs macOS 14.4 or later.

    It is not notarised by Apple, so macOS blocks it the first time you open it.
    To allow it, go to System Settings > Privacy & Security and choose Open Anyway.
  EOS
end
