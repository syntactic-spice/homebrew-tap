cask "silverbullet" do
  arch arm: "arm64", intel: "x64"

  version "3.0.1"
  sha256 arm:          "509274f5df84ba67184fb2ad804cd73cbd32a52862648a6a69a3420acacda217",
         intel:        "86b06b2b9c4c1e54f3ccd1b756ec2aa9eb832003abd7b2a2032afd155872fac8",
         arm64_linux:  "2a6d8180bbe5bfe2237ed9e1603b1b42392a692ec8c446f93bfbf486c402915a",
         x86_64_linux: "6cb2a2f6772dfa43da8e182d5a28805fd27a383f1b3da02c172b9988a94f1798"

  on_macos do
    url "https://release.silverbullet.md/electron/artifacts/#{version}/mac/#{arch}/SilverBullet-#{version}-mac-#{arch}.dmg"

    depends_on macos: :ventura

    app "silverbullet.app", target: "SilverBullet.app"

    zap trash: [
      "~/.config/silverbullet",
      "~/Library/Application Support/md.silverbullet.desktop",
      "~/Library/Application Support/SilverBullet+ Electron",
      "~/Library/Caches/plus.silverbullet.desktop*",
      "~/Library/Caches/silverbullet-desktop-updater",
      "~/Library/Preferences/plus.silverbullet.desktop.plist",
      "~/Library/Saved Application State/plus.silverbullet.desktop.savedState",
    ]
  end
  on_linux do
    # The Linux AppImages name the x64 build "x86_64".
    url "https://release.silverbullet.md/electron/artifacts/#{version}/linux/#{arch}/SilverBullet-#{version}-linux-#{on_arch_conditional(arm: "arm64", intel: "x86_64")}.AppImage"

    app_image "SilverBullet-#{version}-linux-#{on_arch_conditional(arm: "arm64", intel: "x86_64")}.AppImage",
              target: "SilverBullet.AppImage"

    zap trash: [
      "~/.cache/silverbullet-desktop-updater",
      "~/.config/silverbullet",
      "~/.config/SilverBullet+ Electron",
      "~/.local/share/applications/silverbullet.desktop",
    ]
  end

  name "SilverBullet"
  desc "Programmable, Markdown-based note-taking app"
  homepage "https://silverbullet.md/"

  livecheck do
    url "https://release.silverbullet.md/electron/stable/mac/arm64/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
end
