class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.4.69"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "441bb747ac12561a34f0060caf5b929283c2a17e610134ee9e5e24f3b4f96d36"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "82b7713e87b37ca5985afe4ef1eb59640ad0aee90871913d0c363a09c5384b27"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "f8ffc4388422d93515847ff87bc6a6176be31abb25adfb28b71177d24cb264fd"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "daf130202cc4fbb712b58946a544c346d8c4164e3d04501a88fe1d117f37f5f9"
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
