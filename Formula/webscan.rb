class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.5.6"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "dcde9b44d1b7198eb1f3edec39de1de66dd8fe66abd5101d4f56afebcc413f01"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "baaed70b532279ae35f271765a4f23ad3f47f10109a5e8380f0d2c7cbcc71a63"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "90e949e9eb17a6fd6f7f11e8c15f01a82859bfc9e13b586068a07a8761a6f1d8"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "a750ea8e358ec9597c4f61b06a63e8ec3712ade13eae1e9790f3d37811fd6cd2"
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
