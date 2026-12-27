class Localbridge < Formula
  desc "Share local folders and proxy HTTP/WebSocket services over Cloudflare tunnels"
  homepage "https://localbridge.theneritic.com"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AjayShukla007/localbridge/releases/download/v2.8.3/localbridge-core-darwin-arm64"
      sha256 "ba41a45dd8c17a2517713079b0cf50c13c20b3a65433a81cc36a390b852e82a8"
    end
    on_intel do
      url "https://github.com/AjayShukla007/localbridge/releases/download/v2.8.3/localbridge-core-darwin-amd64"
      sha256 "a8ee3b5581c938a1d65cfebf3d890b253d71a56fdc5cbb7289440499d6c40efa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AjayShukla007/localbridge/releases/download/v2.8.3/localbridge-core-linux-arm64"
      sha256 "9229a9f45ad976121a96e4b6716045e4141f936e072ef3f9f606116333818471"
    end
    on_intel do
      url "https://github.com/AjayShukla007/localbridge/releases/download/v2.8.3/localbridge-core-linux-amd64"
      sha256 "4d4a81300138f5f2565dcea55687e66c0c0bf039da7f82aff58d99782065c0cf"
    end
  end

  def install
    bin.install Dir["localbridge-core-*"].first => "localbridge"
    bin.install_symlink "localbridge" => "lb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/localbridge version")
  end
end
