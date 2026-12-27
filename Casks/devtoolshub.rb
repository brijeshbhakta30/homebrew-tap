cask "devtoolshub" do
  version "0.6.0"
  sha256 "b2c53ae0ebf601c5ff0a7e1a4499b8502ce0ab30f7d6739bce12e5de9a13b323"

  url "https://github.com/brijeshbhakta30/DevToolsHub/releases/download/v#{version}/DevToolsHub-#{version}.dmg"
  name "DevTools Hub"
  desc "Menu bar app with everyday developer utilities"
  homepage "https://github.com/brijeshbhakta30/DevToolsHub"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "DevTools Hub.app"

  uninstall quit: "io.github.brijeshbhakta30.DevToolsHub"

  zap trash: [
    "~/Library/Application Support/DevToolsHub",
    "~/Library/Caches/io.github.brijeshbhakta30.DevToolsHub",
    "~/Library/HTTPStorages/io.github.brijeshbhakta30.DevToolsHub",
    "~/Library/Preferences/io.github.brijeshbhakta30.DevToolsHub.plist",
  ]

  caveats <<~EOS
    DevTools Hub is not notarised by Apple, so macOS blocks it the first time you open it.
    To allow it, go to System Settings > Privacy & Security and choose Open Anyway.
  EOS
end
