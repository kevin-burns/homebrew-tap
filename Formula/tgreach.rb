class Tgreach < Formula
  desc "What a Terragrunt change reaches, and which units it can prove are unaffected"
  homepage "https://github.com/kevin-burns/tgreach"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.3.0/tgreach-darwin-arm64"
      sha256 "869e9fb1397168932967d2ba1091d5cdba2377b4315dc3d054a987060c886491"
    end
    on_intel do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.3.0/tgreach-darwin-amd64"
      sha256 "ce7bc73b95277d85f8fa90620adc37854c37c8d91bb73c7620bf930a894d8e38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.3.0/tgreach-linux-arm64"
      sha256 "e6f6cdc5162cb34548bdb56172a11ae46b473aa48ddd13de5b3a7c3b2f4b2978"
    end
    on_intel do
      url "https://github.com/kevin-burns/tgreach/releases/download/v0.3.0/tgreach-linux-amd64"
      sha256 "b80422c6ed57c0978411f9ca8b0ec8fda40e679de61b7ff1598f1e03151467e3"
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
