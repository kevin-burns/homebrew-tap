# Written from the GoReleaser cask template; sha256 values from checksums.txt of the staxdocs v0.1.1 release.
cask "staxdocs" do
  version "0.1.1"

  on_macos do
    on_arm do
      sha256 "50e58b82b1da033538927dec04c00146a02a7140923b9ee994495b02838e329f"
      url "https://github.com/kevin-burns/staxdocs/releases/download/v#{version}/staxdocs_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "39aba3537ae980b890ff0b2eacc2aa2d955e5dbbbeaab85829103de3e9138f1e"
      url "https://github.com/kevin-burns/staxdocs/releases/download/v#{version}/staxdocs_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "6c4782d9facf9ff5740a9b8f4dbae98fa2518f6a0fb78f064057d4cde1f8117b"
      url "https://github.com/kevin-burns/staxdocs/releases/download/v#{version}/staxdocs_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "bcf16b01d24cf27007a49ce63127474446d39a9b16a7bfd2cbddc5bc9b8e2787"
      url "https://github.com/kevin-burns/staxdocs/releases/download/v#{version}/staxdocs_#{version}_linux_amd64.tar.gz"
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
