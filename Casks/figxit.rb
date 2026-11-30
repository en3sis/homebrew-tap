cask "figxit" do
  version "0.8.1"
  sha256 "b70451902359e945f25032c09a4080d1ff7a9c7c544a3b4fb2e0299d437e7c24"

  url "https://github.com/en3sis/figxit/releases/download/v#{version}/Figxit-#{version}.dmg"
  name "Figxit"
  desc "Autocomplete popup for zsh, bash and fish"
  homepage "https://figxit.com/"

  livecheck do
    url "https://figxit.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Figxit.app"

  uninstall quit: "dev.figxit.helper"

  zap trash: [
    "~/Library/Application Support/Figxit",
    "~/Library/Caches/dev.figxit.helper",
    "~/Library/HTTPStorages/dev.figxit.helper",
    "~/Library/Input Methods/FigxitInput.app",
    "~/Library/Preferences/dev.figxit.helper.plist",
  ]

  caveats "Open Figxit once and click Add to set up your shell."
end
