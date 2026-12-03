class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.4.68"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "29078197103fb4064301dcdb38a4841f9364f425e98844d9e9f44308de4f5dcf"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "7406650549c2d6fd4da021be2af37f82c8a63955bc7f497c717fca2af117dabc"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "24894d3e28d9700085777ca08c7f004485959e55f4b26cc34c933056ed1b9ba0"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "106d9c6181fe4e18b94b1011fdaaf9be1a4bd4b0d4fe9f6869e4e1bf7829f260"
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
