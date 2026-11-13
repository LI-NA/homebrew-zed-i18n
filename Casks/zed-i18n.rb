cask "zed-i18n" do
  arch arm: "aarch64", intel: "x86_64"
  version "1.28.1,1"
  sha256 arm: "5b40cec56b346d30d0c9d0fa61b7d367316855e9533ff11ce566e6cb525dcc17", intel: "ce35dcfdccfcdab9912add6a0867ce76bad38d9f266ccd1ac0a76b520310d439", arm64_linux: "926587af553960b23d026112f8a4d710abcd3303cb0822ab98df96b6735e37dd", x86_64_linux: "9d31ac94a4fd8cbf91039c7f75220a7fe5b79d9ab61029d7a20ebc39adb95e4f"

  on_macos do
    url "https://github.com/LI-NA/zed-i18n/releases/download/v#{version.csv.first}-i18n.#{version.csv.second}/Zed-i18n-macos-#{arch}.dmg"
    auto_updates true
    app "Zed i18n.app"
    binary "#{appdir}/Zed i18n.app/Contents/MacOS/cli", target: "zed-i18n"
  end

  on_linux do
    url "https://github.com/LI-NA/zed-i18n/releases/download/v#{version.csv.first}-i18n.#{version.csv.second}/zed-i18n-linux-#{arch}.tar.gz"
    command_wrapper "zed-i18n", content: <<~SH
      #!/bin/sh
      for arg in "$@"; do
        case "$arg" in
          --) break ;;
          --uninstall)
            echo "Remove this installation with: brew uninstall --cask zed-i18n" >&2
            exit 1
            ;;
        esac
      done
      export ZED_UPDATE_EXPLANATION="${ZED_UPDATE_EXPLANATION:-Run brew upgrade --cask zed-i18n to update.}"
      exec "#{staged_path}/zed.app/bin/zed" "$@"
    SH
    caveats <<~EOS
      Run zed-i18n to launch. Desktop menu entries are not installed.
      Linux requires system ALSA and Vulkan libraries and a working graphics driver.
    EOS
  end

  name "Zed i18n"
  desc "Localized build of the Zed editor"
  homepage "https://github.com/LI-NA/zed-i18n"
end
