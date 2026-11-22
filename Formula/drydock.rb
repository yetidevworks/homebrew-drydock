class Drydock < Formula
  desc "What's uncommitted, unpushed, and unreleased across every repo you own"
  homepage "https://github.com/yetidevworks/drydock"
  license "MIT"
  version "1.4.2"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/yetidevworks/drydock/releases/download/v1.4.2/drydock-darwin-aarch64.tar.gz"
      sha256 "02298abbbd724b142cf9de4a6193a4be62132884b074f86db10d3eb6cb331ac0"
    else
      url "https://github.com/yetidevworks/drydock/releases/download/v1.4.2/drydock-darwin-x86_64.tar.gz"
      sha256 "ac3b6cfdae4cbca2ab3d1e726e993603514ce9cee402b3d6650a3d1dd50171cc"
    end
  end

  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/yetidevworks/drydock/releases/download/v1.4.2/drydock-linux-aarch64.tar.gz"
      sha256 "bc2ef5278dd770c97d7cb7d1a4c3a8e14b0be0f0c97b208cdeb3945987ca3b71"
    else
      url "https://github.com/yetidevworks/drydock/releases/download/v1.4.2/drydock-linux-x86_64.tar.gz"
      sha256 "9479f91d50bb4c7ecd9276bdeb066a1bb641cbe8b99dd39c47fec8681c6165de"
    end
  end

  def install
    bin.install "drydock"
  end

  test do
    assert_match "drydock", shell_output("#{bin}/drydock --version")
  end
end
