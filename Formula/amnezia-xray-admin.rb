class AmneziaXrayAdmin < Formula
  desc "Personal CLI + Telegram bot for a double-hop Xray VPN"
  homepage "https://github.com/gaiverrr/amnezia-xray-admin"
  url "https://github.com/gaiverrr/amnezia-xray-admin/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "40dbd363fa2b1c4d5b06a3376e42691a44d37e791ef4a9566486e01f40f892b0"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "amnezia-xray-admin", shell_output("#{bin}/amnezia-xray-admin --help")
  end
end
