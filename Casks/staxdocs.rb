# Written from the GoReleaser cask template; sha256 values from checksums.txt of the staxdocs v0.1.0 release.
cask "staxdocs" do
  version "0.1.0"

  on_macos do
    on_arm do
      sha256 "04dbfcb4553581f1a074913cd352de3dd89dd86500b9e68394f8fa1ff4e53fbc"
      url "https://github.com/kevin-burns/staxdocs/releases/download/v0.1.0/staxdocs_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "eba338a1e0d9fc920c8bcecbc76b7a96203c82591944ad951fe4e7ca15bcd7e9"
      url "https://github.com/kevin-burns/staxdocs/releases/download/v0.1.0/staxdocs_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "2a5bf93a1136335f25da7b34ed2074b3366d0d2821134e863c82c56cf7b69cbc"
      url "https://github.com/kevin-burns/staxdocs/releases/download/v0.1.0/staxdocs_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "5f0806fdecf1f24401d6c7b749bf1f4b8ea3ef894fe914181e0db95e64aaf7a2"
      url "https://github.com/kevin-burns/staxdocs/releases/download/v0.1.0/staxdocs_#{version}_linux_amd64.tar.gz"
    end
  end

  name "staxdocs"
  desc "Unofficial CLI and MCP server for the STACKIT product docs (EN and DE)"
  homepage "https://github.com/kevin-burns/staxdocs"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "staxdocs"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr",
          args:           ["-d", "com.apple.quarantine", "staxdocs"],
          chdir:          ".",
          writable_paths: ["staxdocs"],
          must_succeed:   false
    end
  end

  zap :not_required
end
