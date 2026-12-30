class Drydock < Formula
  desc "What's uncommitted, unpushed, and unreleased across every repo you own"
  homepage "https://github.com/yetidevworks/drydock"
  license "MIT"
  version "1.4.4"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/yetidevworks/drydock/releases/download/v1.4.4/drydock-darwin-aarch64.tar.gz"
      sha256 "1e87f635a40537ddf60d9010d0bc651054562b93351d8b3b4ea9acc98f3953e8"
    else
      url "https://github.com/yetidevworks/drydock/releases/download/v1.4.4/drydock-darwin-x86_64.tar.gz"
      sha256 "30a940da651bbd79ab67a2a266836631ec67c39883ff7219bec1483396a83113"
    end
  end

  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/yetidevworks/drydock/releases/download/v1.4.4/drydock-linux-aarch64.tar.gz"
      sha256 "73b53ab0346c3c028dfecee0070d92d82e29eff67d1b62236832d08dad946adc"
    else
      url "https://github.com/yetidevworks/drydock/releases/download/v1.4.4/drydock-linux-x86_64.tar.gz"
      sha256 "358030559d88e8d8d347ebeb5a23e4f4ab6621c76b8c1638ff5c79b3da23b4a1"
    end
  end

  def install
    bin.install "drydock"
  end

  test do
    assert_match "drydock", shell_output("#{bin}/drydock --version")
  end
end
