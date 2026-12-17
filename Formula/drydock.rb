class Drydock < Formula
  desc "What's uncommitted, unpushed, and unreleased across every repo you own"
  homepage "https://github.com/yetidevworks/drydock"
  license "MIT"
  version "1.4.3"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/yetidevworks/drydock/releases/download/v1.4.3/drydock-darwin-aarch64.tar.gz"
      sha256 "72a16fddc1e1e8ef8e37c2b314e99a4f0e666cc9e76ebf09ea05aa5dcb8063b4"
    else
      url "https://github.com/yetidevworks/drydock/releases/download/v1.4.3/drydock-darwin-x86_64.tar.gz"
      sha256 "730142d6d492a8a37a80b75e95aa4638c1158b2445b64b2cb9341545e01493ba"
    end
  end

  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/yetidevworks/drydock/releases/download/v1.4.3/drydock-linux-aarch64.tar.gz"
      sha256 "ac0bd63637e24bb56fccdb6dbdd8dc2545a8c0686c64bba079689cc92f74c2a0"
    else
      url "https://github.com/yetidevworks/drydock/releases/download/v1.4.3/drydock-linux-x86_64.tar.gz"
      sha256 "ef72198d49a3c02937881f4859cd3eff7ad51353e9267f99ac1354e765cc9f7f"
    end
  end

  def install
    bin.install "drydock"
  end

  test do
    assert_match "drydock", shell_output("#{bin}/drydock --version")
  end
end
