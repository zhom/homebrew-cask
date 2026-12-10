cask "donut" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  sha256 arm:          "fe8291686f97898a47f91f0e4ff5af58374d0a69a387ebc21983593b238d60e8",
         intel:        "082ee5c53582b54f6e8df010860b7444011351bcc21d604b459707779451fa1c",
         arm64_linux:  "0a3100c525cd08414ad76ff6ce8a7d9b9a20cd10d92d9a1b0b65b8fb61392d8d",
         x86_64_linux: "3ac9f1b7a3b05080a0d9945b6aa2bb025c2249fd1f7230e93c6012e5d4524cae"

  on_macos do
    on_arm do
      version "0.37.3"

      livecheck do
        url :url
        strategy :github_latest
      end
    end
    on_intel do
      version "0.33.0"

      livecheck do
        skip "Legacy version"
      end

      deprecate! date: "2026-10-15", because: :discontinued
    end

    app "Donut.app"

    uninstall quit: "com.donutbrowser"

    zap trash: [
      "~/Library/Application Support/com.donutbrowser.Donut-Browser",
      "~/Library/Application Support/DonutBrowser",
      "~/Library/Caches/com.donutbrowser",
      "~/Library/Caches/DonutBrowser",
      "~/Library/LaunchAgents/com.donutbrowser.daemon.plist",
      "~/Library/Logs/com.donutbrowser",
      "~/Library/Preferences/com.donutbrowser.plist",
      "~/Library/WebKit/com.donutbrowser",
    ]
  end
  on_linux do
    version "0.37.3"

    livecheck do
      url :url
      strategy :github_latest
    end

    app_image "Donut_#{version}_#{arch}.AppImage", target: "Donut.AppImage"

    zap trash: [
      "~/.cache/DonutBrowser",
      "~/.local/share/com.donutbrowser",
      "~/.local/share/DonutBrowser",
    ]
  end

  url "https://github.com/zhom/donutbrowser/releases/download/v#{version}/Donut_#{version}_#{arch}.#{os}"
  name "Donut Browser"
  desc "Anti-detect web browser"
  homepage "https://donutbrowser.com/"

  auto_updates true
  conflicts_with cask: "donut@nightly"
end
