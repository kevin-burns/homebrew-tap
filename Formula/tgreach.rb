class Tgreach < Formula
  desc "What a Terragrunt change reaches, and which units it can prove are unaffected"
  homepage "https://github.com/kevin-burns/tgreach"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.2.0/tgreach-darwin-arm64"
      sha256 "fadfb9ba2cc60a640c4b5cd80e59ec9822afcf27b38d30af65af302cdeed71d3"
    end
    on_intel do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.2.0/tgreach-darwin-amd64"
      sha256 "f09dc46941172d5f83150beeef5ce7c2bc571fd2a8c2b41177e5682a78e99285"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.2.0/tgreach-linux-arm64"
      sha256 "6a3f12da13ab70d010caa50e42689949fce4e0e89b008c0937fe2943397e5709"
    end
    on_intel do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.2.0/tgreach-linux-amd64"
      sha256 "75b36a801feb359266f1d943f67967e29419a56de10979533e134abc3b83ea5f"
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
