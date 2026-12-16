# Written from the GoReleaser cask template; sha256 values from checksums.txt of the c7search v0.5.0 release.
cask "c7search" do
  version "0.5.0"

  on_macos do
    on_arm do
      sha256 "845bf4d3abaa6d2e5acac8e29ac65ddd873a034b8ea933028c2a31c8a2823df5"
      url "https://github.com/kevin-burns/c7search/releases/download/v#{version}/c7search-darwin-arm64.tar.gz"
    end
    on_intel do
      sha256 "08f74a7023b81ee958baad1a40e3b87675d97a8a38c9e72d86c8d07c0da09248"
      url "https://github.com/kevin-burns/c7search/releases/download/v#{version}/c7search-darwin-amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "33607b461347ba10be340e54c59a56689890f5adf0cde40c74461016abaccbcb"
      url "https://github.com/kevin-burns/c7search/releases/download/v#{version}/c7search-linux-arm64.tar.gz"
    end
    on_intel do
      sha256 "ca6c8f7e3712886f7ecbee98f8603389e5369681bee184a6cdeb972d98afaf1d"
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
