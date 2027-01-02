# Written from the GoReleaser cask template; sha256 values from checksums.txt of the altsheet v0.3.0 release.
cask "altsheet" do
  version "0.3.0"

  on_macos do
    on_arm do
      sha256 "421c862d7ddb09c7a2bb8e24adac73e8c24910b4b7d7f4fb1ef3e22589ed4cf6"
      url "https://github.com/kevin-burns/altsheet/releases/download/v#{version}/altsheet_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "65cc793f0750675089700a85a2effc3ca99af9f7be1afe5e990c18138013b565"
      url "https://github.com/kevin-burns/altsheet/releases/download/v#{version}/altsheet_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "a7609eb5eba60b3008ce7d422fd97316fbe25f677779b004482504adc139fdd2"
      url "https://github.com/kevin-burns/altsheet/releases/download/v#{version}/altsheet_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "e5a3dd1c97494a7ed5470f3540a7b2f8888243b9ed0472d1cc1a1a57f84b8e64"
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
