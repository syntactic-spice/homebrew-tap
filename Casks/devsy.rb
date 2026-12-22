cask "devsy" do
  arch arm: "arm64", intel: "x64"

  version "1.28.0"
  sha256 arm:          "43544647b8c4c746ae246055b020385cd7488bb6bde60ca84099a2a47f3e921e",
         intel:        "d511bb8fff560e29e6a53c8ef811cf9db2f44575e6183790f72df8faac55901f",
         x86_64_linux: "039f781282c133c1e492537d2a5ed3d62775abdc8dacd8f5f34c92ad08c6802d"

  on_macos do
    url "https://github.com/devsy-org/devsy/releases/download/v#{version}/Devsy_mac_#{arch}.dmg"

    app "Devsy.app"

    zap trash: [
      "~/.devsy",
      "~/Library/Application Support/Devsy",
      "~/Library/Caches/sh.devsy.app*",
      "~/Library/Logs/Devsy",
      "~/Library/Preferences/sh.devsy.app.plist",
      "~/Library/Saved Application State/sh.devsy.app.savedState",
    ]
  end
  on_linux do
    url "https://github.com/devsy-org/devsy/releases/download/v#{version}/Devsy_linux_x86_64.AppImage"

    # The release has no arm64 AppImage.
    depends_on arch: :x86_64

    app_image "Devsy_linux_x86_64.AppImage", target: "Devsy.AppImage"

    zap trash: [
      "~/.config/Devsy",
      "~/.devsy",
    ]
  end

  name "Devsy"
  desc "Secure local and cloud development environments"
  homepage "https://devsy.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
