class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.4.79"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "61a64d81f70e5d20e293f3e56864bc3d7682334d88f1c04c2eeef0dd72c1165f"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "2c3d83b01c010ec2e4ade6bcb43bf20ff3895c3fa10af6b7ff0837cc65e46ad8"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "5c4643cc2dc39a48c9a38bc2f8855aee373ddf345c1e093559fe0ab17f991580"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "9b4c211120147415aa33756d426d155cf35158b22097c2d58d3419b89f91a318"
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
