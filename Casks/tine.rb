cask "tine" do
  arch arm: "aarch64", intel: "amd64"

  version "0.9.3"
  sha256 arm:          "ac4abfc2f8ffd7e37e87f38ccf9b98cce17989adfa860f62bac6c5be84b09ce7",
         intel:        "ac4abfc2f8ffd7e37e87f38ccf9b98cce17989adfa860f62bac6c5be84b09ce7",
         arm64_linux:  "c06426a569803c78d49bc089be3da308b15e640893ef89f53927039840df148b",
         x86_64_linux: "edb25eee28a4e53d8b1e678a4f4103e2a5e972478a1b7384c6548b24c578c918"

  on_macos do
    url "https://github.com/martinkoutecky/tine/releases/download/v#{version}/Tine_#{version}_universal.dmg"

    depends_on macos: :monterey

    app "Tine.app"
    binary "#{appdir}/Tine.app/Contents/MacOS/tine"

    zap trash: [
      "~/Library/Application Support/page.tine.Tine",
      "~/Library/Caches/page.tine.Tine",
      "~/Library/Logs/page.tine.Tine",
      "~/Library/Preferences/page.tine.Tine.plist",
      "~/Library/Saved Application State/page.tine.Tine.savedState",
      "~/Library/WebKit/page.tine.Tine",
    ]
  end
  on_linux do
    url "https://github.com/martinkoutecky/tine/releases/download/v#{version}/Tine_#{version}_#{arch}.AppImage"

    app_image "Tine_#{version}_#{arch}.AppImage", target: "Tine.AppImage"
    binary "Tine_#{version}_#{arch}.AppImage", target: "tine"

    zap trash: [
      "~/.cache/page.tine.Tine",
      "~/.config/page.tine.Tine",
      "~/.local/share/applications/page.tine.Tine.desktop",
      "~/.local/share/icons/hicolor/*/apps/page.tine.Tine.png",
      "~/.local/share/page.tine.Tine",
    ]
  end

  name "Tine"
  desc "Outliner for Markdown and Org notes, compatible with Logseq graphs"
  homepage "https://tine.page/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
