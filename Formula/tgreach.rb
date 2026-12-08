class Tgreach < Formula
  desc "What a Terragrunt change reaches, and which units it can prove are unaffected"
  homepage "https://github.com/kevin-burns/tgreach"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.1.0/tgreach-darwin-arm64"
      sha256 "7a710dd8a983de0294528093041ea8847bec0b63b4019a11124ae6379e0ea8d3"
    end
    on_intel do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.1.0/tgreach-darwin-amd64"
      sha256 "c8582c0e8f620c1f8244d73ca913d1c4e8a59bf75025de5023d8a6ac1380f0a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.1.0/tgreach-linux-arm64"
      sha256 "afc16eb815b059c31fac8862e2e685682d247d58f3bef39eabf5248ad01a19c7"
    end
    on_intel do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.1.0/tgreach-linux-amd64"
      sha256 "472a08405b91a163ecccf7c1df050dd1dba5b6c788c879fd5a5abeeaca59153a"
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
