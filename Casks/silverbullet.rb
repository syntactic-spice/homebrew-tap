cask "silverbullet" do
  arch arm: "arm64", intel: "x64"

  version "3.0.2"
  sha256 arm:          "a38b1a4285d62ea97c34df40199db0d4ea98868d700a93fdbdf2b8eff2fb03f1",
         intel:        "5cdc5e990fdb336c52aa204df924b6752592ef950c1fcbe0de837cc54d3592ad",
         arm64_linux:  "9b57b468691ce04d72d43a89fc0bfd877414400ebe8431ac2b25882635b18905",
         x86_64_linux: "2d12c5f804f92d23c8bf349ab8802e89639b8d5c9a39e3c7992a75701c6383cd"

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
