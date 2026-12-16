# Written from the GoReleaser cask template; sha256 values from checksums.txt of the c7search v0.2.1 release.
cask "c7search" do
  version "0.2.1"

  on_macos do
    on_arm do
      sha256 "dab1c3bd2b3b84aaba8b6eb6109b433d5da2b1fe7f3ac61411ff29ca4269745f"
      url "https://github.com/kevin-burns/c7search/releases/download/v#{version}/c7search-darwin-arm64.tar.gz"
    end
    on_intel do
      sha256 "8493ecf43aab96427b2b7a313e228f08c134538fb38da94bf58a5b8429d8037c"
      url "https://github.com/kevin-burns/c7search/releases/download/v#{version}/c7search-darwin-amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "887b4305bca016df6e3e8cfe6b701ed2e4dc34ef8747ff29639661ba16434835"
      url "https://github.com/kevin-burns/c7search/releases/download/v#{version}/c7search-linux-arm64.tar.gz"
    end
    on_intel do
      sha256 "2633fd81eb013b902c27ed3fc46eb5c202b5319faeaa3f87703b28294c0cd85b"
      url "https://github.com/kevin-burns/c7search/releases/download/v#{version}/c7search-linux-amd64.tar.gz"
    end
  end

  name "c7search"
  desc "Context7 documentation lookup from the command-line, with JSON output"
  homepage "https://github.com/kevin-burns/c7search"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "c7search"

  zap :not_required
end
