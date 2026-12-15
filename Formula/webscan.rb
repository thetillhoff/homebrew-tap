class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.4.83"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "a05d58b41aacfec48af5d4a3201fae4598beb8907f4ad04e5e78b2b5594c7973"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "c455bb7cc4393a7b38944f5e6bb20d4182f5d2b53e18641ace2518ffcebefbc0"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "2a0acae8b0118e71150e7b57bca0ed15881fc02490ee5bba2d9d61ff6541124c"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "ce90310c5de53240de60c957be07aa7d909d0cc709af93157afb1d230e8fb153"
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
