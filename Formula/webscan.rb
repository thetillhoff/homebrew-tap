class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.5.8"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "753c92cac4bfa281b2eaec3c379007d7d4a840a09a126bf76bd7d6b1a76c5746"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "3ec894178551bd382e9999126c05d44715b815ec1e20b12ad98af836aafc2b00"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "022d58705ca87c03d3a393660736ca4ebc60fab90ecdd51f78bc569e3e877bea"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "4daebdb6e9ce67a47f16c92d56bf8f99495e1f7ef4c4bb08b5c0a383a9e7d945"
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
