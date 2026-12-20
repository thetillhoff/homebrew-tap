class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.5.5"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "d1144ef79a2b29145d81411bdeae707270a7f91bbbbf746a3d64b7fac8f5477b"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "4f3d0faac3ded9b0ed33732b726ac8ea045b1d08dd9c60c66a83143dfd65d6c8"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "34f3958a0d343060d4eca5507d4ab03566c442dca9c4d3b7723c63577e58f0f9"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "f9ea284355f92a6a3e355d449fe250162d1395207085213d415399957681a817"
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
