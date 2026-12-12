cask "zed-i18n" do
  arch arm: "aarch64", intel: "x86_64"
  version "1.32.0,2"
  sha256 arm: "8a6eb6fe80ef2e49a508a9420113d45c458269633bf1dc065f9e8975d5af94ae", intel: "f7c0ad3d870bfeccba01fe4be1c1e9c09e3ad5524f8c1e66917ddc569f16a81c", arm64_linux: "162ccc6bda79f3802fe5a48a3bd0aba55f22c74004d5d016c7c1a4cc1ec47b28", x86_64_linux: "437fbc31954efc3332e2fe277122b145e45330b5d6d1ada1e29252e0db57fbf3"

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
