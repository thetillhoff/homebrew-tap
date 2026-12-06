class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.4.74"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "0382eb54f30465a8da0817f1f8c39aa5914e2a6db52a2816bd600aef65cfa8b8"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "30f7355c0034cc2aba4da1c9f8cf43285997e562f5ead3a7113ef5126ea5a886"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "6cd7dbe47f4487dfebdde9b85223a5f872ebcdb9e3041ccd89ee4a9f6e0688d4"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "c5bc9275ee5e4c9768f45c22cbb6b0a80e486017bd6b68fae171810ab82bf8c8"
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
