class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.5.3"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "af33a3960bc1ad98f1ec0ce56b02da7a203f71f206373a7a75e737fa38bb0b74"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "bf282f25b95a68e191a42453d4c139236aaca5124ea9da952f2e8cfcfbe743f6"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "ca5eac865f5c39df7c98a743701cdb407c5cebefe4c1d5fec6ece4ee09f9ce11"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "45a70a83a48d1f36dec0935ba993db629e6befe40745f7c547d96b97dd8a1e6d"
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
