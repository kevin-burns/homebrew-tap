class Tgreach < Formula
  desc "What a Terragrunt change reaches, and which units it can prove are unaffected"
  homepage "https://github.com/kevin-burns/tgreach"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.1.1/tgreach-darwin-arm64"
      sha256 "f930f8e801569e5f2556952e36c34dfd47bcc4f31304fa236aae421dc17e948b"
    end
    on_intel do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.1.1/tgreach-darwin-amd64"
      sha256 "d77369d97bc01e51d59cec85338bed58c55c5e590542e640b5a1a884d94cfa3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.1.1/tgreach-linux-arm64"
      sha256 "5611d2a0b09ebe319b758ed0249af036dbe57fcd6b9e1a0accf8cd2485c485ea"
    end
    on_intel do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.1.1/tgreach-linux-amd64"
      sha256 "3f8f5b3c65770c9378204c796fea438add81c6286f13814d5ad4e3412081e041"
    end
  end

  def install
    bin.install Dir["tgreach-*"].first => "tgreach"
  end

  test do
    assert_match "tgreach v#{version}", shell_output("#{bin}/tgreach version")
    assert_match "usage", shell_output("#{bin}/tgreach 2>&1", 2)
  end
end
