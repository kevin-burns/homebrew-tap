# Written from the GoReleaser cask template; sha256 values from checksums.txt of the ghost-images v0.1.0 release.
cask "ghost-images" do
  version "0.1.0"

  on_macos do
    on_arm do
      sha256 "be5e75ad18b5a1e6afe3e8d594f66f63186b3000ba394462ee659808ca09a5b2"
      url "https://github.com/kevin-burns/ghost-images/releases/download/v#{version}/ghost-images_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "792242e84640619b62d14bd6eec18854d5482ad7fe52f8a6229665901bc0837f"
      url "https://github.com/kevin-burns/ghost-images/releases/download/v#{version}/ghost-images_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "818fb75872e7625e9660cddc0b2dc6a1dc33980924eedd3dcdaa41b74afb85f1"
      url "https://github.com/kevin-burns/ghost-images/releases/download/v#{version}/ghost-images_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "0efb0d9a3fe9475221b6bed8d713ba883932fb1203661cea1971093da27c1415"
      url "https://github.com/kevin-burns/ghost-images/releases/download/v#{version}/ghost-images_#{version}_linux_amd64.tar.gz"
    end
  end

  name "ghost-images"
  desc "Image library and alt-text audit for Ghost sites, with a local web app"
  homepage "https://github.com/kevin-burns/ghost-images"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "ghost-images"

  zap :not_required
end
