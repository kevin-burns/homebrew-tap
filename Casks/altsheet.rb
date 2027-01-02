# Written from the GoReleaser cask template; sha256 values from checksums.txt of the altsheet v0.2.0 release.
cask "altsheet" do
  version "0.2.0"

  on_macos do
    on_arm do
      sha256 "57e21a1d7ceb1ed7cadf727f80c1126044faa6bb3cafb0e86161ad5505627051"
      url "https://github.com/kevin-burns/altsheet/releases/download/v#{version}/altsheet_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "74b91057b13d94e415d955fac68dc35251856e669f581d9bb4f900f625d377d1"
      url "https://github.com/kevin-burns/altsheet/releases/download/v#{version}/altsheet_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "ecbff5c8ae485dfbf4d393b05c6d0936db72260ac2272ace14e56dc3885b78ae"
      url "https://github.com/kevin-burns/altsheet/releases/download/v#{version}/altsheet_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "67141a81c956b46898a920b6b3e3a82247ef714163444e01fcacd30dec8c6438"
      url "https://github.com/kevin-burns/altsheet/releases/download/v#{version}/altsheet_#{version}_linux_amd64.tar.gz"
    end
  end

  name "Altsheet"
  desc "Image library and alt-text audit for Ghost sites, with a local web app"
  homepage "https://github.com/kevin-burns/altsheet"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "altsheet"

  zap :not_required
end
