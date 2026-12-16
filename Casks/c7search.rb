# Written from the GoReleaser cask template; sha256 values from checksums.txt of the c7search v0.3.0 release.
cask "c7search" do
  version "0.3.0"

  on_macos do
    on_arm do
      sha256 "65cba381c9804f5dcb31dac57c4007ccdfce7ed7ba52b34f02bcd37e8b0ebd7c"
      url "https://github.com/kevin-burns/c7search/releases/download/v#{version}/c7search-darwin-arm64.tar.gz"
    end
    on_intel do
      sha256 "3b031e5aacbfd0ecebfb5f2ba05ef19743f85d5e842529161106b86966d4c0e2"
      url "https://github.com/kevin-burns/c7search/releases/download/v#{version}/c7search-darwin-amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "aa68e19cdea5fad646eba04f258c2af71c257c76cd5dca82760e2c4704b70972"
      url "https://github.com/kevin-burns/c7search/releases/download/v#{version}/c7search-linux-arm64.tar.gz"
    end
    on_intel do
      sha256 "cdcd169d99d81c846669a65319fac511f165e228082ecc8ea48165286804dc41"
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
