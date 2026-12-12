class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.4.78"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "4e1fee7d704afee24539db3f8a9e1e1b85f82a487181178efd59bfd54a78ece3"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "9664a49f4451f4f62f0ce746cc7398faf6ea0ab77964a9bfea7f66b4072ee8d8"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "649b8f12390f1526860c05955496d457ea8661da6f7a90973e2c54749fef4861"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "156b172c216b1283ff4a6e799d90c2c0b66948d664472dec7a069c1f32e30010"
    end
  end

  def install
    # Rename the downloaded file to 'webscan' and install it
    bin.install Dir["webscan_*"].first => "webscan"
  end

  test do
    assert_match "#{version}", shell_output("#{bin}/webscan --version")
  end
end
